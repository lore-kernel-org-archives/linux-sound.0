Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798875248;
	b=f6vwzDJsLePtNc3XJWjVK8JKoL4yXvIdXx3e5qQLnpe33VDgtY6fRaAVRjVdQt7vRJmA
	 LGKaureALqFggXU3cOJ5O3WmTgpoRIWgwqU1vAdKbj1OfR2eq+3Fl0TwFn2PFoOfHO1b/
	 Mh1ZagvTjLja3vHo31MjwiEUSnR1WDZ5o0qGU77h24gQ/IzHdTtH1TczZXN80FxER5hN9
	 e5cig+dWXVotl29g78d6Ux35o9EbYod7YZ43fWfB/t1SLnBFQ/t9l1zv/1vP8UtTZqT94
	 6Jkbl4vtHVeaw/KVxUKKnHBaYaUexeHmDLQc+RPEpfEUZX3UkuJGbvOEnsW+ZJiOshA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798875248;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rHdoQsOZwNqxZhvSWae9iF7bItziP4s9l6c9cTFTRJA=;
	b=psroxOHYR5By97evFp+QL7FpaMtGxUFnJJAtlJrEddJvor8bJWAxypA7AnrXdPQq5Bw8
	 qhPKHk5Lc5OT6VR1ZkvwaMEBjkxrsDVnn+OfhHJoZyiJzzJnq5dVi6DsChN0hxKQgCjIt
	 kOWOuhSk8k/Sj9jv5XrAQqEG3wFSVcvEPJgJxIj0izaaiXOzx/Kl6IksVo8sKGxenJXTf
	 Sas7IaSDudZhv50rxbUqtlVMeVAJ4laKzkS6Sv1ls1RL710hETfgAuw6ENhafBiruwibP
	 ebN/MBMzS8eCOuziWOntT23t4/vcWfkzRNBDB65SFCstYvVA0JapcQQYZcVmUpw4C1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZXFPcv7w;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15B90606A31F;
	Sat,  2 Jan 2027 07:34:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZXFPcv7w
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798875247;
	b=rZ/+Kkh+P/atjP599FsxcbLJrB4O+wyAiD5l1WqEFVcecOjWaXrxFjOx4LIDZvliKxC9
	 TAyJgsSqD1Hpk8gr9L48YHhOKSOUP/8x8hu4BR4HnpBHW3D+CnBkNVvJH3bRXjscXRXY+
	 +zeTQC6bZ3J8w4LLFUYTJbNOJDLrE15p2n40+DMCFco5k7zJUyt1V1Y3k+C3SL8HHROyF
	 WUdStyrVvJ2Jwf7yJqI/XQt+UKztXtg4pgaRNN2FNcA7utPEmWhlMl74muBIq19aHOnhN
	 L8y4OUpBkMxD2Ro57wmBOZj29jO3C7JkRmld6Gjz2uuBZSIYiIF/mN6DTgwDn2kBqfA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798875247;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rHdoQsOZwNqxZhvSWae9iF7bItziP4s9l6c9cTFTRJA=;
	b=OnpUZeAogVWWRZYp/O4xDBcHF6nQjRi/Dwm9AZ1MSOdUZPEoc4/NzyCnTDjwRVGB7WZZ
	 bGmxsnLHmu4RY7DI48LS0BSwCclYROVGrplBTugE1kV5M4/iPZIlsR+Su7Wmg4+VjUeF/
	 mUUkBjidAJUk0/CxYLPOMvApFDPAHIZjyOTeqJTBW7RWule7w8RZfRcDIYP9nCSKDw/+b
	 aRJIxzfYZjIdAJG1cZpnXICftuDzBwFfsWUkq/StIbs+iD4HhmrbjrCoKgJmqY1XP2mNT
	 zrv+mTTnnG7TY1DYAvxE/u5lqfJs3ZgWlkxbWyULKtun3+WUWgv4fpNUK9ew+1j/aGw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2F6331F000C4;
	Sat,  2 Jan 2027 07:34:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798875247;
	bh=rHdoQsOZwNqxZhvSWae9iF7bItziP4s9l6c9cTFTRJA=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=ZXFPcv7wekKC88dPpi6rqsA/ItIJ4fWPou6MhN/bK7xgIIXeiIh6gemxROB52X8oa
	 VGk275W457tYZ10JcdIKVZ6melfTTqWXia98iARgk6O5a96K6rMCqTaJRsbCwJmEBd
	 cHow97GMGSLCGay/WXAq6WjjeGBNumOxFQ2toVvMzU5pUztxSzSUiTYffqBHs/mO1n
	 iVDSaHZlcXB5OjfeVZglmKsDwEpk7im9MBhiw6RX35k69HvuMPWDD03+bBUB3MMnAO
	 dx4wHbHneN9NQdUntetHE8/aPZXebwwzgWZpxia58aBVPl+qxcYUzjS8V7yviTgZB2
	 jGZboxXYMj+vQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B1277594CA;
	Sat,  2 Jan 2027 07:34:06 +0000 (UTC)
From: Jiatao Shen via B4 Relay <devnull+qq2524715857.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 15:34:06 +0800
Subject: [PATCH] ALSA: usb-audio: Add QUIRK_FLAG_GET_SAMPLE_RATE for Razer
 Kraken V4
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20270102-kraken-v4-quirk-v1-1-fae39333a64d@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBA0avIrB1IUsXSqxQXOo46DaR1olIQ7
 27U5Vv8v0FkFY7wyjZQXiXKNyTYPAMamzAwSpcMzrjKWOPQa+M54FrgtIh6JCq5KB/PlixBqn7
 Kvfyv47u+HZf2wzSfG9j3A2WJnLVzAAAA
X-Change-ID: 20270102-kraken-v4-quirk-cc5e4538bc1c
To: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>
Cc: linux-kernel@vger.kernel.org, linux-sound@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798875245; l=2043;
 i=qq2524715857@gmail.com; s=20270102; h=from:subject:message-id;
 bh=SLWm0YwQXIzSKMZLoLYyDh8uiNaB7ZRq9gsl/LxeDYg=;
 b=ZO1321YuHNFah8eQ9IHIDE/jLHiz2bKUhlulUS5hMfWAeNgnSR5V55nGLKBo2VTvV9GNH3F5K
 V1DNKe7QXQZCvEV6xugESuvq6jSZ3jUoIV9XrA6eaDH4JiJTogw2h/A
X-Developer-Key: i=qq2524715857@gmail.com; a=ed25519;
 pk=/7ob3RBfoU53LRk1SjKeSwtO2sYiPZOTAmyWx6i+rWg=
X-Endpoint-Received: by B4 Relay for qq2524715857@gmail.com/20270102 with
 auth_id=2090
X-Original-From: Jiatao Shen <qq2524715857@gmail.com>
Reply-To: qq2524715857@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiatao Shen <qq2524715857@gmail.com>

The Razer Kraken V4 headset in both wired USB mode (1532:056b, "Razer
Kraken V4 USB") and 2.4GHz wireless dongle mode (1532:056c, "Razer
Kraken V4") exposes two UAC1 playback interfaces: Chat (interface 1,
ep 0x01) and Game (interface 4, ep 0x02), plus a mono capture
interface (interface 2, ep 0x81), all with a single fixed 48000 Hz
rate.

On both PIDs, the Game playback endpoint (ep 0x02) advertises the
Sampling Frequency control (bmAttributes = 0x01), accepts SET_CUR for
48000 Hz, but STALLs (-EPIPE) every GET_CUR readback request (bmRequestType
0xa2, bRequest 0x81, wValue 0x0100, wIndex 0x0002), logging:

  usb 1-10.3: 4:1: cannot get freq at ep 0x2
  usb 1-3.3: 4:1: cannot get freq at ep 0x2

Add both PIDs to quirk_flags_table with QUIRK_FLAG_GET_SAMPLE_RATE so
the unsupported sample rate readback is skipped. Verified on both
1532:056b and 1532:056c with usbmon and snd_usb_audio.quirk_flags that
the errors disappear and playback/capture work normally.

Cc: stable@vger.kernel.org
Signed-off-by: Jiatao Shen <qq2524715857@gmail.com>
---
 sound/usb/quirks.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
index c6dbe5457..33aa207e6 100644
--- a/sound/usb/quirks.c
+++ b/sound/usb/quirks.c
@@ -2741,6 +2741,10 @@ static const struct usb_audio_quirk_flags_table quirk_flags_table[] = {
 		   0), /* Doesn't have the vendor quirk which would otherwise apply */
 	DEVICE_FLG(0x1532, 0x055e, /* Razer Nommo V2 X */
 		   QUIRK_FLAG_MIXER_PLAYBACK_MIN_MUTE),
+	DEVICE_FLG(0x1532, 0x056b, /* Razer Kraken V4 USB */
+		   QUIRK_FLAG_GET_SAMPLE_RATE),
+	DEVICE_FLG(0x1532, 0x056c, /* Razer Kraken V4 */
+		   QUIRK_FLAG_GET_SAMPLE_RATE),
 	DEVICE_FLG(0x1532, 0x0e06, /* Razer Kiyo X */
 		   QUIRK_FLAG_GET_SAMPLE_RATE),
 	DEVICE_FLG(0x154e, 0x1002, /* Denon DCD-1500RE */

---
base-commit: e98de5351ed1f153c653cd434b09554201607764
change-id: 20270102-kraken-v4-quirk-cc5e4538bc1c

Best regards,
--  
Jiatao Shen <qq2524715857@gmail.com>


