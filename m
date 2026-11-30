Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057104;
	b=LFkD+mXMtZHaFanlCptYU7Lz5Zb+x4Jmc1FVUazWo6lyTTXh9qfIMAPWO2DRAF4zoAQb
	 Q9230wsp6/E/2kZL54dIqL/GpF6JbA8knz2PljNaB+gO9wS88pv7Dn41AC6GfSdhqLym6
	 mMqUTKMvcWpGsW5OyN0T4AZI4ZYOOebR7Q1Y145aDVBa/opH/rCv82Dr92nruYbouaEqp
	 1n4NkllUtSxc/XplWASDLe24+ebxVxqUrTaIChgQ/Hyl3jfYT87JjxUK7KwDNkeI8X3M3
	 MLXSXRE8ceVfBmvQ1Guniys2p37b/RCsbKkDCZgXEHuVnGu4UjkfH++hG0Lu2S36Q7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=odNXaPZ4Asw4kkaQbFAKAmp65Ukmh5UkC3mU0mEIyRY=;
	b=sDa8lOiF2aXCsiPpri4OTpzTCZl4zBtW6NC0orHt/qrjea08hWo5QTvnqESp5golZRa0
	 NLqo2NHLU8r+cArp+BKyBMgIvOBvVKGpR09jvBdTNcjQ04lv0Q81qi2P9cBxDACzbIpF0
	 W+1nwFJ8O3IMrhmCiCPL3zZmsyICEV1hdESipUCc8A3xGHyPOQYlzTTeOFxpuCfbBfnCQ
	 OS0cJegaXPuB4YC8q4tBxtsKcgGDXsGHGBg3fuXMXUgwQ9Wap64yx4MCKGSbMSo5kbWdF
	 ctGB7BEmlu0kMI9JX58bflBwj9jE8BddpY6gtYP1kjmPMCI/fCb9MTRcrVd/zBBEETg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CrJ78JpT;
	arc=none smtp.remote-ip=209.85.167.177
Received: from mail-oi1-f177.google.com (mail-oi1-f177.google.com [209.85.167.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F857606A330
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 16:45:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F857606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CrJ78JpT
Received: by mail-oi1-f177.google.com with SMTP id 5614622812f47-57ed36fe509so342134b6e.3
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 08:45:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796057103; x=1796661903; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=odNXaPZ4Asw4kkaQbFAKAmp65Ukmh5UkC3mU0mEIyRY=;
        b=CrJ78JpTVlgbU4izuv0TJbrjVaBv+hVwKTGWucYyHEbrLOFgpG+VQQE5w6munGRSvm
         JPj9DtGZWK4PawZxx3NnXF0r7M6K5Cppy1nRFuxnaSZMGPH+EnwcpWlKD47eQZWO5LkB
         r/9Lmz2/4sy5UFOYFGhyYH9XpTDtAbM+tO9EIOMZH+Z5W3eRqsMuSAcxr1fNLUHbAY82
         iOYxm+cb9Pad5EC6Kjrpb2w9WU/g0vmwXC9CVKpxvREYX7O+CcFF9RA1ycBQBzsPQewq
         TltoNxiGnQ6xoBHNQb57M833+qCOgpm1xzwQRyr9AbWkOfUot/1tsJ9kXQellhOBcTOb
         dzZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057103; x=1796661903;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=odNXaPZ4Asw4kkaQbFAKAmp65Ukmh5UkC3mU0mEIyRY=;
        b=Muabo2HwSkfGUjezL3HQHu2lh8IEe+VlkvGXQ4M/S0JJ0Y+jyKLBpNEnZwPvJA7hB6
         XU00lyWqg4gweMz2I/7jQe2tYovVpo1KTUMQHr8imxoo6UxH5QkHhkGWI0rUYkGTO2Yo
         z4RPfFBlRm+eO2xS5sWaqCtEzAdHY5E5ZmYjNBgXfn9q4JuKjmC4X0HMFwHXEd/NAgdD
         e06wZBzwse+UGqa6CFN62SSCwdluwi0f6mxgnHf3nfg0Rpu8HBatDJJbU7CoNoUnQvjY
         CBtSkkcLMUCl1LVRlA+44BFa5Q1gb/ULVRa431ovfKyEs1xN8l9MwpLI00XubqQ+TA90
         WwoA==
X-Forwarded-Encrypted: i=1; AL+hErFNdjca2t18JVki0ZBwlLgD/jSi4Xglt5NtkaCgmmPxVBm/+LrzIuyalsC58Y3w3YUx1xyD5aoo2Av6Gw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9M3ZWXIleHudljZP1K/LwC1Xsnycb/RfMKmRvwsaNGrmBhfgur
	VLLm8sUbGMKSms636eKTw9nJi81la+UdgZLJ21iJMh8tH5kcyTX3xHXH
X-Gm-Gg: AZFdTZe97V9N3Xfkm1uulPhHsscv056YuPGVKtqnsBSICOA9CnfZSLpD1uJcu0hqawy
	+IDGX1qsFthRq0cf4c1WvivNZM29R6VKdQb+vsXNA2fBPNx98vC09SRDTQpNXd3OS+7PNrGL/Vq
	ulPHbpr3Pwk2cZ7u5NtIiFpdDMXaq1q2sdrhJBaFGNG0NyN4nSyurX3fVPTZybifttyCqZ0SrIv
	vYse35YXjlUgrNE4WoaPUbqjP8AWnDyzCE6DfiWiMx/dlrJpBtsxAnHeh0XzrmOKB+Vk/DL9glV
	qm+nAMKuyhFFYB6jaaWkaPCx1R1hL9ETpLBZyj8hn78luaPEwAgbod2+flpCpg+FclQdciTkNuG
	xGICU4axJ0AlogQ7lMmxchYsMXNSmxV0QnpTH6aOAJa9BaZDeEAcHataZD25qY7+b90F3pmY1IW
	eyIXdPhW3hHzNFG1+dCtw7if+KcwFo0O/i0XPIE1w4MNp5OI4JzAu6tO2nhtgGYHGtgg8idhuJH
	FIzY2nEzCxfPc3k+KaD/+LkbrZLInULGFmLHosteBJBItXQGY5thgSjK5z+9FMBZ3AU/J+JqgeS
	ukGz6vc3UwUADS2Da9dAUHT8imkb+nGOwM3XyovQYc8SvA==
X-Received: by 2002:a05:6808:1992:b0:573:fc:19af with SMTP id 5614622812f47-57a089106d2mr36355264b6e.14.1796057102940;
        Mon, 30 Nov 2026 08:45:02 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5f7ae7dcsm28002053fac.8.2026.11.30.08.45.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:45:02 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: [PATCH v2 01/21] ALSA: mixer_evo: Remove double end marker device list
Date: Mon, 30 Nov 2026 10:44:08 -0600
Message-ID: <20261130164428.2930348-2-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130164428.2930348-1-mrwillporter@gmail.com>
References: <20261130164428.2930348-1-mrwillporter@gmail.com>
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

From: Christian Ruppert <arc@gmx.li>

The evo_devinfo array accidentally contained two end-of-array markers.
This isn't harmful but not very clean. Remove one of them.

Signed-off-by: Christian Ruppert <arc@gmx.li>
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_evo.c | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/sound/usb/mixer_evo.c b/sound/usb/mixer_evo.c
index c327b82c8d2d6..26846108a3e1a 100644
--- a/sound/usb/mixer_evo.c
+++ b/sound/usb/mixer_evo.c
@@ -196,10 +196,6 @@ static const struct evo_devinfo {
 		.usb_id = USB_ID(USB_AUDIENT_VID, USB_EVO4_PID),
 		.controls = evo4_controls,
 	},
-	{
-		.usb_id = USB_ID(USB_AUDIENT_VID, USB_EVO4_PID),
-		.controls = NULL,
-	},
 	{ 0 } /* sentinel */
 };
 
-- 
2.47.3

