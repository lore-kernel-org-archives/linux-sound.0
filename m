Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796391275;
	b=LUyu34mfk/lRCpngE2YQVpBZpblweFC3pSQj3lpUUfMUkFxyWwj9AlDdQgzAvh4A7TLk
	 EGURZy15zjoHY0KbBjbeT68lTQOflSisBdhvof/FOh4obTonuTWgaJEKpnMxtJqWO91T5
	 8JDeWYugumBxkVxnHS6bmsjg0vmeQt0giAlLNZidjIZXsjG3HOmI6kdVg6W19xMTqDjwi
	 DBf5JQPZurtbvPHFwtS3d42kiBLZJJpoKIHX39qWSl9BEhiND/kSw+xCgXnsHYAoWBu2h
	 V2dRf2n6uu9p2+uknyr66EQt24OFloxc15j4Fn5x7RcWspkjr2eFgL6LHTj57adKRIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=LcRXYdixZ4GJp7fRT8C79/Sz8w+CK7jcshw0INdvPRY=;
	b=N6H+aYLIZfDO8S2e47zMhHYI+MncZFRDbPALLojticlRZpQHKEIE28hoj+jiviaVuoue
	 spQ0jonHUEgMXbwyf24dnwC7lF9TPlO68ViCGCihqPd2ZKJPFOg38fl7pQDHMyT6HtDC5
	 hc1Ai1Iudo9eS7Y6D97MT1uT5deK8wflxow/0ywq3N/C3VYP/kPveB7JxOkmG9jsHvZpf
	 CojKmGoriv7J/c8ZTaeYG7QuBk9mPTsmyzYdB6GAv4TiIcYpUbecu4U92gW6nc61erCBQ
	 TByMa0np55ZmgxcR8Nbz5sampu17RTcAcsQZaRvd1UYdTWjw7d/jfg5OpDMSrKUGlsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HkV8vRSr;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8968E606A322
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 13:34:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8968E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HkV8vRSr
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so979926c88.0
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 05:34:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796391274; x=1796996074; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LcRXYdixZ4GJp7fRT8C79/Sz8w+CK7jcshw0INdvPRY=;
        b=HkV8vRSrO6XZvfQgx7nxDpa7w5QmKWHJB9we7eeJcJYeAjUpcc2WpC7eAxEVev1mT9
         OQtVO4iR2VF1DgibiUqTkp2Mk/pqDlVq/baPO5jTWO16G6fmsw7FCgBOQoalbf++tHph
         sFWE3MslXafFbV4H3ZanMbJ0M7p33+DGg/HkS3tjZkj+rqEtIGism5zFbI53ie8/GSHZ
         LDuE12RoIcqhrUKr1af6glUMjGb38C+2CQS/ZpeVQ/PlWuzDWpHVHozZ/jscur0HL2Vt
         Byq+S0nfW5LjovKSIRNOQ/+T/aa5bFK82S5XYPEwPcRqL6JHko4xxJr7405PmAsP9qzu
         IFRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796391274; x=1796996074;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LcRXYdixZ4GJp7fRT8C79/Sz8w+CK7jcshw0INdvPRY=;
        b=eb0w+DKAxGaD7fVG0kTL5rwYjD0nwmIn1LkO4u1iBCBjZwWgn2FyH0XN5LLI2z6Znl
         0YlGLXaXIGkH0CZgkWKOoCkPobnJJnrlvHsDZX/RKdya79WsZP0YBeSwHenHkskN94lr
         6ioKnt6JYlF5FfJ9ijWGeVRkAj9w5oYWuIAQ7Ic1qyAzDYjDadYQ4s57XsZpFbmEFaR8
         FX4HLnYmS2en+5LY2uANkUzlyTyqk5sTvXnCmcM0R7VvHkfNzDFTK0G13G/TI9ZDgh8v
         ByIfY6zTHEF/46lxXWecQXGEwMvsRhYdJpT/14yiOC7qJPvPp/s4UO9je7cC1Fz06Vlu
         3C4g==
X-Gm-Message-State: APuU4Z+6na2LtdfppeInQ7VXEXrFI5f4ofMX48rzqbJb0NjswH1wyIIt
	M2QhjXtTjpZomY1o9oShKJKELwSXzXzDzqSq8PcjUJ1Hq05Jr9zww/wg
X-Gm-Gg: AZFdTZcwnxB59KMfGLJF09NGyeiVr7PijYid2eDlBe6+D7l7aVggub7clXiho5GCUZS
	uUwt8Dv6tvPmuQ6Z+xFzpKHMB8DVSbMJSM4/ferniJDX0aFD8IikoHiuL47uEc5lPWhgal2Cmm5
	8ctfvAVeWAfh09pXajE0ObxeYiu5y+suL6x3ij+r5zqyAYyEtfjrtF5RvMXjNxTSVX+J7u54K96
	P9YZ61TGsZgeHvRpil7H8oZtmX0mHeiTXAl9u9cUz31ZueKwJEi9fMhGkAs7rEUHgz2phyWiv9Z
	SuLpyHP8vk4zwUYaHO42OUw/ht5F6PA/wx6XXClb8KGmMT4cHPSetJvmfFm4KEEOkDrMeU6iPe5
	LrrpPoKqaG/pnn53efL6fJGlalnnt9InaG/YlTL4Otztt2veZZGS5SySN/mVOFe9lvrXFeG/ziW
	A2/CZSSsvIUekoEbSULIcJn1jMvvfbfftZE5nR/+QgS6kvQhM6r0gw6ac6I1SLQfl3FiYcdf3ho
	lx0wVdT3gaHp0lFGDE1LOO7DHXFC3FffNvNgtCnEPJYimG1rVCODvTpyXPmT/Yr2yeUVT3t+iFr
	5VsZRs/jeLVbJNHYmL2z61n6tV5+0WUaNEECr2wjEhjsdv+RX5XtwA==
X-Received: by 2002:a05:7022:b181:10b0:1b3:af3a:e793 with SMTP id a92af1059eb24-1b5d6fd4394mr1914853c88.0.1796391273355;
        Fri, 04 Dec 2026 05:34:33 -0800 (PST)
Received: from ico.. (softbank060117076056.bbtec.net. [60.117.76.56])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6451976sm6881734c88.10.2026.12.04.05.34.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:34:32 -0800 (PST)
From: Daisuke Yamane <yamane07ynct@gmail.com>
To: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org,
	Daisuke Yamane <yamane07ynct@gmail.com>
Subject: [PATCH] ALSA: usb-audio: Skip packet header in Yamaha ZG02 capture stream
Date: Fri,  4 Dec 2026 22:34:29 +0900
Message-ID: <20261204133429.247377-1-yamane07ynct@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The Yamaha ZG02 (0499:1516) does not send plain audio frames on its
capture endpoint (EP 0x81). A usbmon capture shows that each
isochronous packet is laid out as follows:

   4 bytes  sequence number
   4 bytes  payload length in bytes (96 for 6 frames, 112 for 7)
  96 bytes  6 frames of 4 channels, S32_LE (112 bytes for 7 frames)
   4 bytes  the same sequence number again

A packet is 108 bytes for the usual 6 frames. The device sends 7
frames now and then as its asynchronous rate adjustment (1 of 24096
packets in a 3 second capture), giving a 124-byte packet. The sequence
number advances by one per packet with no gaps and keeps a constant
offset from the host's USB microframe number, so it appears to be a
counter locked to SOF.

The driver copies frames from the start of each packet. In every 125 us
packet, frame 0 of channels 1-2 therefore receives the sequence number
and the payload length, the remaining frames of channels 1-2 carry the
previous frame's samples, and the last frame of channels 1-2 is dropped.
Channels 3-4 happen to stay aligned. On channels 1-2 (the streaming mix
in the current layout) this is heard as constant distortion: a 1 kHz
sine played into the device and recorded back measures THD+N of about
-8 dB at every level from -36 to -6 dBFS.

Skip the 8-byte header with pkt_offset_adj for the capture substream.
Set it from a new snd_usb_set_pkt_offset_quirk(), called on every
prepare. snd_usb_set_format_quirk() is not enough: it runs only when
the data endpoint is newly prepared, and as the ZG02 uses implicit
feedback, a running playback stream may already have prepared EP 0x81
as its sync endpoint when capture starts.
The 4-byte trailer is not copied because the frame count is derived
from actual_length / stride (108 / 16 = 6, 124 / 16 = 7). The
implicit feedback calculation also uses actual_length / stride, so it
is unchanged.

With the header skipped, each device frame is ordered microphone pair
first, streaming mix second. Capture channels 1-2 become the
microphone and channels 3-4 the streaming mix, so the two pairs swap
compared to the layout described in the commit that added the quirk.

Re-decoding the captured packets with the 8-byte offset gives a signal
whose second difference is uniform across all six frame positions of a
packet; the current decoding shows a discontinuity about 70-140 times
larger at frame positions 0-2.

Tested on a ZG02 on v7.4-rc5: a 1 kHz sine looped back through the
streaming mix measures THD+N of -7.8 dB at every level without this
patch. With it, the two channels measure -75 and -78 dB at -36 dBFS
and -105 and -108 dB at -6 dBFS, both when capture is started first
and when playback is started first.

The usbmon analysis, the change and this description were prepared
with the help of an AI coding assistant; see the notes below.

Fixes: e7c66b3e249e ("ALSA: usb-audio: Add quirk for Yamaha ZG02")
Signed-off-by: Daisuke Yamane <yamane07ynct@gmail.com>
---
Use of AI tools:
- Claude Opus 5.5 (Anthropic), used through Claude Code in a VM, under
  my direction. It decoded the usbmon captures and found the header
  layout, wrote the change and the changelog, wrote and ran the test
  scripts behind the notes below (loopback THD+N and microphone
  recordings) in a VM with the device passed through, and wrote the
  test script for other ZG02 owners linked at the end. I connected and
  operated the device, spoke into the microphone for the recordings,
  and reviewed the change, the description and the test results.

Testing notes:
- v7.4-rc5 (19cc08c1a6a6) with this patch, ZG02 passed through to a
  QEMU/Incus VM, ALSA hw device. The unpatched module was built from
  the same tree for comparison. The quirk entry from e7c66b3e249e binds
  the device without quirk_alias.
- Each order (capture first, playback first) was run after rebinding
  the driver, so that no earlier capture had set up the substream.
  Three runs of five levels each.
- Now and then a single recording had a gap of a few ms in the played
  tone (THD+N -14 to -28 dB) with no header pattern; it was repeated.
  This is a playback glitch, not related to capture.
- Microphone pair: on the same v7.4-rc5 kernel, a microphone on the
  ZG02 was recorded with arecord (hw device, 4 channels, 40 s of speech
  and silence). The speech is on channels 1-2 (identical, as the input
  is mono) with peaks up to -22 dBFS, no clipping and no sign of the
  per-packet pattern that the header causes on channels 1-2 without
  the fix. The same change backported to Ubuntu's 6.8 kernel gave the
  same result in five recordings.
- A test script for ZG02 owners who want to check this patch (loopback
  through the streaming mix in both orders, optional microphone check):
  https://github.com/Ponsuke07/zg02-capture-test

 sound/usb/pcm.c    |  1 +
 sound/usb/quirks.c | 17 +++++++++++++++++
 sound/usb/quirks.h |  1 +
 3 files changed, 19 insertions(+)

diff --git a/sound/usb/pcm.c b/sound/usb/pcm.c
index 57a2649..1d86fe1 100644
--- a/sound/usb/pcm.c
+++ b/sound/usb/pcm.c
@@ -697,6 +697,7 @@ static int snd_usb_pcm_prepare(struct snd_pcm_substream *substream)
 		return ret;
 	else if (ret > 0)
 		snd_usb_set_format_quirk(subs, subs->cur_audiofmt);
+	snd_usb_set_pkt_offset_quirk(subs);
 	ret = 0;
 
 	/* reset the pointer */
diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
index bd00db8..cb3b58c 100644
--- a/sound/usb/quirks.c
+++ b/sound/usb/quirks.c
@@ -2138,6 +2138,23 @@ void snd_usb_set_format_quirk(struct snd_usb_substream *subs,
 	}
 }
 
+/*
+ * Called on every prepare. snd_usb_set_format_quirk() runs only when the
+ * data endpoint is newly prepared, which is not the case for a capture
+ * endpoint that a running playback stream already prepared as its
+ * implicit feedback source.
+ */
+void snd_usb_set_pkt_offset_quirk(struct snd_usb_substream *subs)
+{
+	switch (subs->stream->chip->usb_id) {
+	case USB_ID(0x0499, 0x1516): /* Yamaha ZG02 */
+		/* capture packets: [u32 seq][u32 len] frames [u32 seq] */
+		if (subs->direction == SNDRV_PCM_STREAM_CAPTURE)
+			subs->pkt_offset_adj = 8;
+		break;
+	}
+}
+
 int snd_usb_select_mode_quirk(struct snd_usb_audio *chip,
 			      const struct audioformat *fmt)
 {
diff --git a/sound/usb/quirks.h b/sound/usb/quirks.h
index 0a723c2..38b3d13 100644
--- a/sound/usb/quirks.h
+++ b/sound/usb/quirks.h
@@ -27,6 +27,7 @@ int snd_usb_apply_boot_quirk_once(struct usb_device *dev,
 
 void snd_usb_set_format_quirk(struct snd_usb_substream *subs,
 			      const struct audioformat *fmt);
+void snd_usb_set_pkt_offset_quirk(struct snd_usb_substream *subs);
 
 int snd_usb_is_big_endian_format(struct snd_usb_audio *chip,
 				 const struct audioformat *fp);
-- 
2.43.0

