// Some models send the silent-reply token with the message tool when they mean to stay silent.
// The token only silences a final reply, so this cancels such sends.
export default {
  id: "no-reply-guard",
  name: "NO_REPLY guard",
  description: "Cancels outbound messages whose whole text is NO_REPLY.",
  register(api) {
    api.on("message_sending", (event) => {
      if (/^\s*NO_REPLY\s*$/i.test(event.content)) {
        return { cancel: true, cancelReason: "silent_reply_token" };
      }
    });
  },
};
