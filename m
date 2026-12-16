Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797390802;
	b=dE3nNT+D8+KNUlX+7AoR0mIlaGTi9/HuZsrkDPr6Gc3UqHRG0OX9YNCVcaS2EOEXYfOm
	 zo92hIZGzL2i29ni35NM2RJw4Ec6cyzqZQvji7GnCAVrDwRFmh1zijNufgoy2KJDQIx1J
	 qc5wS/n6nAlL1YeD4pr2iqznGDBslpYYxssYsC8Hm5XNKlPDM+OV3NLSd9/oXgCLPS0j9
	 2CaxTcn31wdiECOXqB7ck0AF+mHuQlpylZ7tbOY2A1lpmPZNKD9QeaBep68M1kzL6E7qz
	 3Qe+PIdBrK2VdgqhUU80s2+32ssxDgUNu8y1bQEujozooRhbPeE0hha++Zd65fS0Q4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797390802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=McnOBZ0JHltu4En4BQh3UjpNNXIk6FXt7EBmevhneUk=;
	b=eta7Xrrr/D1K0mfJ3v6Gus1BnrpmelhFsjOXtWBnEH5F/Rqr8M75NlcepWOlOWG9mhT/
	 Hdkhy9yA/DOo6wEnXbhFGfsdHhnjuZ/lnTImLVN/olPH6HysLi2Ffaah3M9uP15Ki6CPs
	 K0UJNqC8NwFuNyAbdCnVrxVzou7sqqTLNTq1phqNsOkAq8l5U/MuOIby+NQmYhaKhIaYn
	 eRnfm+xgB05FeCrbdoP85yQhC7syR98MPdoZlsY4bYG08AimX68p4a+uPnFuIzSgm7oql
	 kbvJHGs+Cc4MNVrl3qv6/GBYsjhjZBCyiiuchty+7RAe2dGDM6BEr9f5WwbT05EBN9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ysrg4vEW;
	arc=none smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7E1D606A327
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 03:13:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7E1D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ysrg4vEW
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b4ea3c5afaso12763627b3.1
        for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 19:13:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797390800; x=1797995600; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=McnOBZ0JHltu4En4BQh3UjpNNXIk6FXt7EBmevhneUk=;
        b=ysrg4vEWnkXI17v/AgBNdw1c68LuGupH9QtOJKG0M7JFlHr49hY9SYPjs3fP25eoTZ
         +HCjb66tFD9PztkiQzg/j/KxSXQhMwmSMx7dmkUtDyl7hGSRjp2ptLQmkalOWKfXPrNE
         QMdDDKtzFcEMl0zKeT9c/z+tK5XE4C13xKTo6mtufc13TjhHEY7sbYnLPhTqI89yMIg1
         pP+i9dH3bK6ilcLPCkossWeuuVZGRjsi8ll6qAY4a2RBJOgRKWSkIVwBJemmKfA0J62c
         1emOjRrq9akcVCPTaY4IcM3njE15fk9ymWzgbgWqsP3Hb1IZEc+O9RYZ+VNdsXVj/R8y
         2Y/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797390800; x=1797995600;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=McnOBZ0JHltu4En4BQh3UjpNNXIk6FXt7EBmevhneUk=;
        b=nbv8fRJqvpedP43IaT04ucDz7+qMFEbrh9Xgp2hmtyUWl3rb5GZq2/TeRoTGt3ZR6e
         tzjist5T5/coU7o8OKg89thbkQzmd7UufHnusms/nOGJAJ5qoanqd+LJ0fwCoWrhMVci
         8rHczONt3WTZmkyxNDZA3Gt/lBW5buqehXpWM8+r0EGwA+F9L0j2v3EB9HWzN9FGPzK5
         cNQRnPEo7n/4wu7lrVQ8vy0ORcZ4WOzfTY5CGxlpGbcRE3d9N4bh8xyqCNhA+kH8HbZE
         AqlWD8WHAWy81HK4sdmCweuE0iLcDSlgi6Ln1azx3zPvvAF35I+lJwkacohJPQcjY3lB
         hNbQ==
X-Forwarded-Encrypted: i=1; AL+hErFdFufiMBI/yzo2cUekECSmGkQ5I7kuwcplUxTEFnwJM8C765ZejIHpe0nktvvueyzekjYRo38mJowM6A==@vger.kernel.org
X-Gm-Message-State: AB4q+uHTYBDFCyhehWzWUtjibXw5HslbiuQJiq/vI7XYyhcvdtG21qlm
	5Jd1MzIAH07ovXfjX0ibW1Dcvo6hONC9yT8lloxsHC2U52+ZRc5RnHgC
X-Gm-Gg: AZFdTZfASMEBG7aV3mvc3ZY/hybi0ruaqVSJqypTDCttFThMKYtT00X7mudf4OlfQLJ
	9+OHgQM/lPgo/PxN2JkvPpOt/5dxyOgVN7svgPedTm/GV/eB5u1Dyie2wHWYeEuj3xV80ur25N2
	J1du9Q3I/RzCvaSu/340Wv6HdmeMuGXIoZxhvlN5syX4B+qaPKAI+M+lzcoSMeG4PR8ZNB+dlfF
	aFvNWCVYGWugwXSb6nRS7LitierldUTeIYg8uaoxt8E4Gpp8jebZqIJyEsTQf09SQRxioLFVgQF
	ewl/VMfwS2890JPuhfqxe3ElGYaDmFEakyTuhwdjvsZxVnoowC3VIJgDxxaMTK7/CrJBnDGO5a+
	fF6yF537O4PcbCFnyeObRx3ZAloRiBPQDo7qE/2tKawRY1tFQRD+FJ9sT7CgyM4PnEuEXhAH0vr
	K/TsaVEIAsM2vdcF59pQIS4+L62+82IKwKNtEDFPbux/gb7+7uaVAPVTqjK3GVNwiVIWo2vghXR
	q1fyJeWJF9J0aGBwB2dPpTHvZ7/iwQ08VL9M3niKWplx6Lp79Hu9dH2SHGtWoJUd8lxqUYbsTye
	DdsXVSBN1JNK0bJaQeTielrXM0awQH83umw1jFjefHB+UBNxjNxjiF+cGJqyCP9b2+wRaDYoDAk
	5kN6Q0cq3TmEJ+21L1mKY+Rvp2psanoAbnkYtx8jo7Wg8zYLW0+1a5qvUdj54N25Yk9aByvvfjv
	ZCVL9Fio0=
X-Received: by 2002:a05:690c:6f82:b0:8b7:a7d4:ab6d with SMTP id 00721157ae682-8b7bf2485b5mr2780537b3.19.1797390800469;
        Tue, 15 Dec 2026 19:13:20 -0800 (PST)
Received: from alsa-dev.int.suenodeluz.com.do ([74.244.193.145])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8433823sm18435707b3.14.2026.12.15.19.13.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:13:19 -0800 (PST)
From: Frank van de Pol <fvdpol@gmail.com>
To: tiwai@suse.de,
	perex@perex.cz
Cc: corbet@lwn.net,
	khan@linuxfoundation.org,
	rdunlap@infradead.org,
	fvdpol@gmail.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 12/13] ALSA: jockey3: Keep the card across a device reset
Date: Tue, 15 Dec 2026 23:12:13 -0400
Message-ID: <20261216031214.1454822-13-fvdpol@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216031214.1454822-1-fvdpol@gmail.com>
References: <20261216031214.1454822-1-fvdpol@gmail.com>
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

Add pre_reset and post_reset callbacks, so that the USB core keeps the
driver bound when something resets the device. Without them it unbinds
and probes again, and the card goes away under the applications that
have it open. The driver does not reset the device itself; this is for
a reset started from outside, such as usbfs USBDEVFS_RESET.

pre_reset stops the URBs, then reports an xrun on the running streams.
post_reset brings the device up as reset_resume does: the
initialization handshake, the rate, then the URBs. A failure there is
logged and the driver stays bound.

Signed-off-by: Frank van de Pol <fvdpol@gmail.com>
---
 sound/usb/jockey3/jockey3.c | 55 +++++++++++++++++++++++++++++++++++--
 1 file changed, 53 insertions(+), 2 deletions(-)

diff --git a/sound/usb/jockey3/jockey3.c b/sound/usb/jockey3/jockey3.c
index 3e18eb05c9069..6424f04fff6ad 100644
--- a/sound/usb/jockey3/jockey3.c
+++ b/sound/usb/jockey3/jockey3.c
@@ -2704,8 +2704,8 @@ static void jockey3_disconnect(struct usb_interface *intf)
 }
 
 /*
- * Bring the device back up after a suspend: the initialization handshake if
- * @init, then the rate, then the URBs. Caller holds rate_mutex.
+ * Bring the device back up after a suspend or a reset: the initialization
+ * handshake if @init, then the rate, then the URBs. Caller holds rate_mutex.
  *
  * Stops at the first EP0 step that fails, since on a device that does not
  * answer each one waits out a full control timeout. The URBs are started
@@ -2814,6 +2814,55 @@ static int jockey3_reset_resume(struct usb_interface *intf)
 	return 0;
 }
 
+/*
+ * A reset of the device, which this driver never starts itself: usbfs
+ * USBDEVFS_RESET, say, or another driver on the same device. With these two
+ * callbacks the USB core keeps the driver bound across it; without them it
+ * would unbind and probe again, and the card would go away under its users.
+ *
+ * rate_mutex is taken and released within each callback rather than held
+ * across the reset. The USB core calls post_reset() only for an interface
+ * that is still bound, so a lock handed over from pre_reset() could be left
+ * held for good. In between, the resetting thread holds the USB device lock,
+ * which keeps jockey3_pcm_hw_params() off the hardware.
+ */
+static int jockey3_pre_reset(struct usb_interface *intf)
+{
+	struct jockey3_chip *chip = usb_get_intfdata(intf);
+
+	if (chip && intf == chip->intf0) {
+		scoped_guard(mutex, &chip->rate_mutex)
+			jockey3_stop_urbs(chip);
+
+		/*
+		 * Running streams lost their place. Told only now: a stream
+		 * that restarted before the stop would lose its data as well,
+		 * without a second xrun. One that starts from here on gets the
+		 * ring post_reset() starts.
+		 */
+		jockey3_report_xrun(&chip->playback);
+		jockey3_report_xrun(&chip->capture);
+	}
+	return 0;
+}
+
+static int jockey3_post_reset(struct usb_interface *intf)
+{
+	struct jockey3_chip *chip = usb_get_intfdata(intf);
+	int ret;
+
+	if (chip && intf == chip->intf0) {
+		scoped_guard(mutex, &chip->rate_mutex)
+			ret = jockey3_bring_up(chip, true);
+		if (ret && !jockey3_err_device_gone(ret))
+			dev_err(&intf->dev, "Could not bring the device up after a reset: %d\n",
+				ret);
+	}
+
+	/* Never non-zero: that would have the USB core rebind the interface */
+	return 0;
+}
+
 static const struct usb_device_id jockey3_ids[] = {
 	{ USB_DEVICE(RELOOP_VENDOR_ID, RELOOP_JOCKEY3_ME_PID), .driver_info = JOCKEY3_ME },
 	{ USB_DEVICE(RELOOP_VENDOR_ID, RELOOP_JOCKEY3_REMIX_PID), .driver_info = JOCKEY3_REMIX },
@@ -2840,6 +2889,8 @@ static struct usb_driver jockey3_driver = {
 	.soft_unbind = 1,
 	.probe = jockey3_probe,
 	.disconnect = jockey3_disconnect,
+	.pre_reset = jockey3_pre_reset,
+	.post_reset = jockey3_post_reset,
 	.suspend = jockey3_suspend,
 	.resume = jockey3_resume,
 	.reset_resume = jockey3_reset_resume,
-- 
2.47.3

