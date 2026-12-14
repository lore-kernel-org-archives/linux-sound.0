Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272544;
	b=KPu5bDO/S+1ErKZhqnolHiaEtZOtgYHsAUwZz51HcoXy4XnL/PL08VEucRAfLJAhpapQ
	 lrzNpG1n5ZIEnMuhtdUFefyklvR+Uygzkan/eTJ+jQl27CAFIpYGg8UlVYDJrBqhPnVyv
	 jQBbZimmBLj8U9HcQV65ZEC7Iu3sjl0PsV2CwW0uYcW+DP/OYB52W9VmPFvimsgNApuer
	 1/QWioKJ4iDk6eUxvuALQX8TGwQdpFyuGmBNLfYUfMD9n5kKM1CYUxWkqTa0n37v9CClF
	 TNocjOExjxoupr+DdxGqchAr0HB9c5HwxUEdhYTGBmQk9n4m1+PcGOArTKqYp7/pp+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Df1YDDJbdQ58xFUIcqZM7HzekY97ZErRfK4GRfAF+Z4=;
	b=rkEe9SQuNjI2SHd8dKPlNrK2dsOFzakWvwOp/DL1UG2d2lNOW5IcShMvSyvMySzvaaGA
	 BN5bEh/kurXquJvBUu5pz2v6Qynu2UHe+HQ44k5UsEcq241wk5N8L0h4luRcb+yNJZMES
	 rT1uQ3fiLZjPlKbB97zpEhtSykL1IcC8iE+DVr9qIYC4dwuvP0OjsHT/ByWJuzjPuceqz
	 0CxWC6JbR3v6UFoCfg5YhHpdfTSstovCXKXaNcs8aroDNz+BZmiZemisj43Okxh0FIXV9
	 a+PHxU/yJiCsamR77PyGQGJjvMTvTvvzLyQZy0EsiavrJe5xHabCwHsC3fNE8FeFzOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="frq/yFST";
	arc=none smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8FD4606A326
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 18:22:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8FD4606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=frq/yFST
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-677bc4704cbso3741335d50.0
        for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 10:22:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272543; x=1797877343; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Df1YDDJbdQ58xFUIcqZM7HzekY97ZErRfK4GRfAF+Z4=;
        b=frq/yFST0qOFcZGpgnxAKKoVEvy8Cjl3TzRa0BneObZYzBmyvAhvSUfNKZ3Wc/Ygl+
         FrHtlBEuzd91wD/XW2kJZ2yLuOeaBh5YuhCKTQjYguxONX62fNL7IS7aTGEkOjYAwQWS
         ArBIwj5RTSkvXbbNShVQ/M02yeER23lzrftk9DQ3CNhGWJAraaX1DHZKUAGKl/0ldVae
         Mi4YfRx9vptpimZHCrsTW0PJaadWSajefSqRBhH2svp0jCJkwWf16ohhyB2sG+YWl8gh
         NGP75j0TqQu5fGJ6O6PJbS2BTfvqYmsLV4FEtlOUlqvH5Y8m89GMUaI4D/Y7GzTuA007
         gYcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272543; x=1797877343;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Df1YDDJbdQ58xFUIcqZM7HzekY97ZErRfK4GRfAF+Z4=;
        b=AbGKs3xPAhSXWOLXYIxSqaW6SNwh968ER8HJklN/PIYylr/hS0uggPKshCDcrY2Qe9
         NKL2vUu6RiilKUH5XqGHCdqGO0irT8WZOEaVywOUXDNtR/M0ZW2utUKbRu3iTPhwueTw
         p4nBHn3QqLHdBbEezYcryz/Uh6ev0wTJ7cGIfcSDKzN9MCT+PV1qeHpGLAkumA72y3Gu
         sLbiyfN0MzPjPVzMgMhvK+P1s4wNIMD3wyOWu0wgPC44bKTrgqRv5bfbDTwu1YsiKyrv
         0IIb6QXgXpEor/MUe67kLyjsXLijHo+G0K0MZA78xMduAVVFSda7lHRzYAlpdCIbiNok
         xKrw==
X-Forwarded-Encrypted: i=1; AL+hErGShzRUvwhi79/7sWL3q55nJZbmvn/nlSfNwm2HW/V69ItoDb1fV0ahiH3jctsB0sJbzikP7udZ3eOS3w==@vger.kernel.org
X-Gm-Message-State: AB4q+uE1BIfGwHdPebwM2+8fHVYU5Khm0MdwZlglsSwzzhHibeLl5Tiq
	QuD4IuGLakhGR843P/iZu/wMG9lMRRc2FBoDtG4iVjxWCay4O7wnEQox
X-Gm-Gg: AZFdTZek3uV/EIgXZ8/xrW3OXSylJ+BydSUtpjI6DdKPBXQ8FGsHKthlmGs7ve+PjxU
	oI6g8qLSN5ZQHVGIIE4W3p9zxsNRMF0derBiRn2H3ZcpOf+ca6I1MauiS+phFloXdWAdfcdOP5F
	4PAprp4s/bS+xYuVMVodcmBXR8UNwe6bldIGEHNoLbUCzVtJchUeaRJ0D+JCLbizODoB63YZ9No
	h7kWgflRFgLNOWe8BJS1ZzLLt7emMIZozYY2MxgKrDN4+r7SBMThSE5ghZNacrJi8sMXSrT7Vnd
	xuCVoe07AgWaIp/N2DsQG7JsH/84fvy0UzjC6lolUthKrkj99Nk/ChXzHqtaDu0YK94fnS5i6jT
	q+wYuU4IdzblFz3XemchdkMlY1MdyKyK96IdPqo//Qk6gzTWkX+5LW5nXQiUktFMkeccTI4NqvO
	Q19VwaT3r+hwvYVYGXXikZTpmxvNgghF+qGU8KZBYFyN/bpbVpqadPqG9+MV6fQR+6chWxtKrkb
	t93DbgKZxOMCcxLw9Cty/SZiwGpan0ltg59z9wc/9jIXClf0+ynQVmFAQZOlMXIhtX5uJoRQDps
	H2DT9RTQeWuMlk+gKp0PK99YnlyozZfhkzovQ10zteJzVUJlQ5JMSkTkV3Ov0+jOdIdPbTWf2H8
	ag+aBGaJ2hjWHgXcBYXCFE9GEXubqq/P9cCwPiEf62cMdvwws+QNY8RmIQ2/yGw==
X-Received: by 2002:a05:690e:d82:b0:67d:b7ed:26c3 with SMTP id 956f58d0204a3-68067cc7c0bmr3261513d50.1.1797272542901;
        Mon, 14 Dec 2026 10:22:22 -0800 (PST)
Received: from alsa-dev.int.suenodeluz.com.do ([74.244.193.145])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68069642f5fsm3361725d50.8.2026.12.14.10.22.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:22:22 -0800 (PST)
From: Frank van de Pol <fvdpol@gmail.com>
To: tiwai@suse.de,
	perex@perex.cz
Cc: corbet@lwn.net,
	khan@linuxfoundation.org,
	rdunlap@infradead.org,
	fvdpol@gmail.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 12/13] ALSA: jockey3: Keep the card across a device reset
Date: Mon, 14 Dec 2026 14:20:58 -0400
Message-ID: <20261214182100.412414-13-fvdpol@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214182100.412414-1-fvdpol@gmail.com>
References: <20261214182100.412414-1-fvdpol@gmail.com>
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

pre_reset reports an xrun on the running streams and stops the URBs.
post_reset brings the device up as reset_resume does: the
initialization handshake, the rate, then the URBs. A failure there is
logged and the driver stays bound.

Assisted-by: LLM
Signed-off-by: Frank van de Pol <fvdpol@gmail.com>
---
 sound/usb/jockey3/jockey3.c | 50 +++++++++++++++++++++++++++++++++++--
 1 file changed, 48 insertions(+), 2 deletions(-)

diff --git a/sound/usb/jockey3/jockey3.c b/sound/usb/jockey3/jockey3.c
index 5a889c44f90f0..6fa7e73a0c9ac 100644
--- a/sound/usb/jockey3/jockey3.c
+++ b/sound/usb/jockey3/jockey3.c
@@ -2655,8 +2655,8 @@ static void jockey3_disconnect(struct usb_interface *intf)
 }
 
 /*
- * Bring the device back up after a suspend: the initialization handshake if
- * @init, then the rate, then the URBs. Caller holds rate_mutex.
+ * Bring the device back up after a suspend or a reset: the initialization
+ * handshake if @init, then the rate, then the URBs. Caller holds rate_mutex.
  *
  * Stops at the first EP0 step that fails, since on a device that does not
  * answer each one waits out a full control timeout. The URBs are started
@@ -2756,6 +2756,50 @@ static int jockey3_reset_resume(struct usb_interface *intf)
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
+		/* Running streams lose their place; tell them before the gap */
+		jockey3_report_xrun(&chip->playback);
+		jockey3_report_xrun(&chip->capture);
+
+		scoped_guard(mutex, &chip->rate_mutex)
+			jockey3_stop_urbs(chip);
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
@@ -2782,6 +2826,8 @@ static struct usb_driver jockey3_driver = {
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

