Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798672740;
	b=zIl4T9El2wOkezCI9xWD/86FOzwT/TRpZpk/L/gluXEVA2Iy1OFKO/DsuWs2JdSbzkwC
	 Bla/xpiS8/o63TqQq5ivDQRTwzUzfOiVAUBoRf2qopFGhWzD3T7k/CuZBCfe8wC3gUfh2
	 bDAf5bWHqq6VBZ/XgxyQJnkBl/o+zb3Txk2zaE+YuFu9egbg/GkDu+8QrSGMdO68m4hn5
	 +1OWdxRAC3gGcOxErcXC8IdyWcMGsOhBRjXrRjrpPF9CuDpwF68xBGdqA5lZgn/6Mbx1h
	 V5rO6vgKEK35ZjMHLdV3d/FfGV1zZuWSXPKVYChHWWC5COXbxX9kHqe+lc7DJos6B7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798672740;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DYVFasXiqXZYyNI5ISu5qZ/HlQaECVMcDLw4utWoK1E=;
	b=CkAI5ptnhQzMvsjWFHn007qWVvWlq0fGAfBwY7OtSqzvTv2Qk2KGhbyxR7z4UNMFILEK
	 tLSCwB6J+QA6YvmjBmrS58mMPmdB2TzjZ9LZ5oiN9/oLdDGRVIuSr4eYPnlTS14NGEFXO
	 ve2+2eZpdHG+DUxs4fZeQUQEpGEL5CeypF94vLl90Xx3r5xDlVjLbDxyrsy1K8zCws040
	 SDDCrXDJ3gA9+5q14pl3wtIAJiOfMUzahhylCOiu8BlLDBS5oOU1QCW9q419DhgMjqONE
	 4IOEu88A/ednnle0qYsHENytD2tZ2cwG6lfFdtKEIuccHjsJUedgMTA4bMRC0Py2Xgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N6FjiHc+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEA5C606A31F;
	Wed, 30 Dec 2026 23:19:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N6FjiHc+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798672740;
	b=nnMJVBSo0Bkx5JEFahiXLw6eUivy8dRMl0w5XhshbaQtYkkoM8JI8tbXI5v9fB2OEP3/
	 PG9wAmlWO2ATr7fZ0tEPXAGQdLLSvv9Dm6GOedovU+OpSH3dsMAjMaHzebhvEnSHAIlTB
	 PNWUQsEzqD62A1o/ZO4xZiENx+K4swBa7meiTl2vs6Z2kfEm6sTdymryYZr6aBldwahNa
	 COXxYpuaczAXopEGRbAdqOXFOtbJfrvndqDi5rTa4MgRTaKOVdK7Ybzxap0DV2f1jjhMl
	 LiuDC5NWtSsY76uWQzR0xeC7aDhzAEIY2ScDpY0ZFNcPNzhhQXEeFSli4iTMf07XoVA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798672740;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DYVFasXiqXZYyNI5ISu5qZ/HlQaECVMcDLw4utWoK1E=;
	b=YA40MCjbPBEtuzJBZ8CkNtOo3lwD1Q2PUIrw17WZVVSzGnXLL303xKYJ3ueB5KgEpGA9
	 JzN6wJbTefna6LpAuAFfaiiQh8asP412MDPvTx9kFkrx7NhCf5ivRr46pclIDzbacoPfS
	 CiJJdK2+CCyjv5jpvKKyzzb535ZvrMkmWowUMRx6OEOWSWjgCIzwnJe0dPY8zIPL7BfRG
	 Vcqm9fjb/BVowmhyCxIKo3kd9XrJmtwI62/+jPTnaxxaJzQqrQRZasOfaW4CB8f/ULz5u
	 PIkw8dXzRGP9vTl6UVmB7Mp/Mw2vseG/VNOpaXpWKxCUaLYfiuHbB2mSw/99B3iG2aw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C44521F000DA;
	Wed, 30 Dec 2026 23:18:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798672740;
	bh=DYVFasXiqXZYyNI5ISu5qZ/HlQaECVMcDLw4utWoK1E=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=N6FjiHc+UmCd+7cDkZu9Z4P3rUyewXXCQMQv660wZ42DWU0hx+2CVYfSG/gNNGJzi
	 bfvesUttwRJ2IO6STy7yi+ZXRHJ86FB4uh8COMBnjOv+ebl2P1KOrreSN/SHlZqgDn
	 XdlVIclnaLz4h3zgwxS+TnPaDuFmzJyy0xlINu20HxL/dA8oG2eht+NCvkGLqcjnsU
	 sLGYKAregH3BgfM2NXkUcKlx8lgpGycw/S4OpwOGQ3A/jmCukrt/xSdWFKReHb4AIz
	 14c5mfj2wM0MVh0vwKxXS+HtDOyT5t2QJY83QTmlWbFrfmNN51lkf+gWoJmlFTf7/p
	 qCvMJKnmGOxHg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2468E58CBD;
	Wed, 30 Dec 2026 23:18:59 +0000 (UTC)
From: Philipp Stadler via B4 Relay <devnull+ansysic.gmail.com@kernel.org>
Date: Thu, 31 Dec 2026 00:18:52 +0100
Subject: [PATCH] ALSA: usb-audio: Fix transfer directions in Mbox 2 setup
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
Message-Id: <20261231-mbox2-setup-direction-v1-1-b5f47005a5bc@gmail.com>
X-B4-Tracking: v=1; b=H4sIAFuRNWsC/yWMQQqDQAwAvyI5G3CjVepXxIO7pjaFqmxUBPHvp
 vY4MDMHKEdhhTo5IPImKtNo4NIEwrsbB0bpjYEyKh3lDr9+2gmVl3XGXiKHxQp8ZIUjDlRV/gn
 WzpFfst/fpv2zrv5j9m8G53kB8zZ0fXkAAAA=
X-Change-ID: 20261231-mbox2-setup-direction-50412ec277b9
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Philipp Stadler <ansysic@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798672738; l=3446;
 i=ansysic@gmail.com; s=mbox2; h=from:subject:message-id;
 bh=l6gq+HNY2SnwqWuP5BcZ2lkt1Rn1KOHIKL0NBhZi06Y=;
 b=V5UZsjy7cq3H7mLdnv4izWCbrmEaca1pEwoA0TgynahG/vPpG4CebLDHtXYdbDvs6plCWH8ly
 O6u8oPppobPCM/ngXPTd7mprxXWpo+XU4GRMBin+vBMa+sO1zs/Peln
X-Developer-Key: i=ansysic@gmail.com; a=ed25519;
 pk=u3WJuolMbga/3MqoVb6vhOZKY9UzDtiPYsO5B4v5lyY=
X-Endpoint-Received: by B4 Relay for ansysic@gmail.com/mbox2 with
 auth_id=2055
X-Original-From: Philipp Stadler <ansysic@gmail.com>
Reply-To: ansysic@gmail.com
Content-Transfer-Encoding: 7bit

From: Philipp Stadler <ansysic@gmail.com>

mbox2_setup_48_24_magic() mixes up the pipes and buffers of all four
control messages it sends.

The first one is a class request to set the sampling frequency of
endpoint 0x85 (bRequestType 0x22, host to device), but it uses a receive
pipe and the uninitialized temp[] buffer. The USB core follows
bRequestType, so three bytes of kernel stack are sent to the device
instead of the sample rate. The other three read the frequency back
(bRequestType 0xa2, device to host), but use a send pipe and the buffer
holding the rate to be set.

As the pipe doesn't match the request, this also triggers a warning when
the device is plugged in:

  usb 1-1: BOGUS control dir, pipe 80000280 doesn't match bRequestType 22
  WARNING: drivers/usb/core/urb.c:419 at usb_submit_urb+0x5bd/0x670

The warning was also reported by an owner of the device, together with
silent playback (see the link). Whether this patch restores playback
is not known.

Send the sample rate in the first message, read the current rates into
temp[] in the others, and use the matching pipes. The requests seen by
the device stay the same, except that the first one now carries 48000 Hz.

Tested with an emulated device only, not with a real Mbox 2. On mainline
(v7.4 plus merges, f69035c81d74) the device received ff ff ff with
CONFIG_INIT_STACK_NONE=y and 00 00 00 with CONFIG_INIT_STACK_ALL_ZERO=y.
With this patch it receives 80 bb 00 in both cases and the warning is
gone.

Link: https://bugzilla.kernel.org/show_bug.cgi?id=222453
Fixes: cb99864d40e4 ("ALSA: usb-audio: Support for Digidesign Mbox 2 USB sound card:")
Signed-off-by: Philipp Stadler <ansysic@gmail.com>
---
The device used for testing is emulated, so a test on a real Mbox 2 would
be welcome. The test script is available to the maintainers on request.
---
 sound/usb/quirks.c | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
index c6dbe5457..5aed67950 100644
--- a/sound/usb/quirks.c
+++ b/sound/usb/quirks.c
@@ -947,7 +947,7 @@ static int snd_usb_nativeinstruments_boot_quirk(struct usb_device *dev)
 static void mbox2_setup_48_24_magic(struct usb_device *dev)
 {
 	u8 srate[3];
-	u8 temp[12];
+	u8 temp[3];
 
 	/* Choose 48000Hz permanently */
 	srate[0] = 0x80;
@@ -955,14 +955,15 @@ static void mbox2_setup_48_24_magic(struct usb_device *dev)
 	srate[2] = 0x00;
 
 	/* Send the magic! */
+	snd_usb_ctl_msg(dev, usb_sndctrlpipe(dev, 0),
+			0x01, 0x22, 0x0100, 0x0085, &srate, 0x0003);
+	/* Read back the rates, the values are not used */
 	snd_usb_ctl_msg(dev, usb_rcvctrlpipe(dev, 0),
-		0x01, 0x22, 0x0100, 0x0085, &temp, 0x0003);
-	snd_usb_ctl_msg(dev, usb_sndctrlpipe(dev, 0),
-		0x81, 0xa2, 0x0100, 0x0085, &srate, 0x0003);
-	snd_usb_ctl_msg(dev, usb_sndctrlpipe(dev, 0),
-		0x81, 0xa2, 0x0100, 0x0086, &srate, 0x0003);
-	snd_usb_ctl_msg(dev, usb_sndctrlpipe(dev, 0),
-		0x81, 0xa2, 0x0100, 0x0003, &srate, 0x0003);
+			0x81, 0xa2, 0x0100, 0x0085, &temp, 0x0003);
+	snd_usb_ctl_msg(dev, usb_rcvctrlpipe(dev, 0),
+			0x81, 0xa2, 0x0100, 0x0086, &temp, 0x0003);
+	snd_usb_ctl_msg(dev, usb_rcvctrlpipe(dev, 0),
+			0x81, 0xa2, 0x0100, 0x0003, &temp, 0x0003);
 	return;
 }
 

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261231-mbox2-setup-direction-50412ec277b9

Best regards,
--  
Philipp Stadler <ansysic@gmail.com>


