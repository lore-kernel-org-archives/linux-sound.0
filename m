Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797138279;
	b=sS7W5QxBZCHh/nNPeDjNH1/vWcsZ/XiYxBPVU+59CySbdtDHcWOtYYSXTq99Ofw5bHdu
	 kcFRy6lnOf426v6QPk9DdblGC/C5Bl5HzxSvKve3xJMGzpCtcrAgQG2DF4VpMon6MASpD
	 rindNg4SgSc8x22C7x1lY+VzL04zrg3RNjNYkLhRiRJjU+Lrixj4TJPikdC1bgukwhwvd
	 KZTWRyeZIDONTlpmwrkjx8f+gKzXCGX55cAKQbbfcfVxtcx5/lAXq6dMpy+RzGUA50GCQ
	 tWyuqzqHR+Vtso8/NL+hAciAsJMK58dE3eSDV6C2q/lZDRazOcJimTH4sWbZl6P1RJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797138279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Q2AffK9NOIcKDeSRGrZAhEBLMp2aOI6TALpQ40yYFy0=;
	b=oxXgY06KC8CaOD1AnVOOix+WqKjFdaOd80vm1GVmMDV/43VxAozZCpWQ+F2fKL5Yyn92
	 Xo0/mDI3ucVDUSPtb8zD3SaQxwYE0ewjhHHv5+bnWrqlLWp2a9ZlamLo2v+aAZ191+KVq
	 /ITLq6PuDQUq+fXgriZ3mDM8cx6ni5MhJwogjFfhbKJEeNK90rCChzskZnbQvz0yQE7+E
	 Yebfr0KEbIpl1WRU8Cijub/i6WGlm22rvBz6bn7Wst2EaFrRvCLLmNRzbfKtzddVkxWeA
	 /9tbchi48oqGlwaRZG9z2ftkzcU2G8fd2rHlaKUpPrkjcCCY7JrS0D7Z+gTJHvVvHnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gRiwgVbn;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5E14606A329
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 05:04:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5E14606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gRiwgVbn
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-71ae5389c00so1527939eaf.2
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 21:04:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797138278; x=1797743078; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q2AffK9NOIcKDeSRGrZAhEBLMp2aOI6TALpQ40yYFy0=;
        b=gRiwgVbnO0NVY+E7tkFIF3+cfkv30vkc6hc7RlOgkiDzX1qY3bhS0YxSNmVW9MDmv5
         DVqdpY8T13yzMD+lp+C9s44CfPLG+LL+C9DrInLQ0lv8jBtlPHB2W2LS6E2ZZO8APE5u
         ktyQLwGMn/Q1ir9P8K0P6j8cAzDLBo3B57/EHSX2rShu8sCvo/xHnnVAN8+sLH+zcdF9
         LaZJc1vFMCTGm72eoaxLaIV8P0mDMZ6FhoJIDSQQJtzLZXwEoZJqjeBo0c+H69BrCL/h
         v0K/f9ptCGyrbtezte+kp0OY4uYoqTsdPjFXPpZu0ILwkrM5m1uwd18qytxzTweU8R3F
         R+3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797138278; x=1797743078;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q2AffK9NOIcKDeSRGrZAhEBLMp2aOI6TALpQ40yYFy0=;
        b=XV8slPLtxegl4ywUpWddgpHtRPWr09t/ZAilIKXJIryeirDeSeN6BhLAbWVSBjZACT
         +Pzs4F8k0DeOAK9V3EHZmEYw9tpDOa/9tTnP+lLxUeHTdYzEvfGRvpS7WyoE6oh52Pz+
         ai/3wj8s4vTkkJi/c3LTBkqc7hpuskpPIp21OKtQzDw5fdr3J5ryS2dZpQ3M2SKGgwuS
         mFYNKNcItN/BZ1q0BRi2HSQIZwWGpIqSg4ogdnqBWicmQntPREH5Kw1UJXzJRf+gkq5N
         U+OhjXug+gxvzJsBnyx/A3nJ2ergpzAN2f9PJZUOI1N9B31N2VWLDsWqw76h0NVZJsZp
         s/Vw==
X-Forwarded-Encrypted: i=1; AL+hErFSvYFYB6UPOt9lQ5gOE6dBMUqSBKyIOIGmlTOTat3Qky+siGZRj/anSu2B7qZCrdVctQc9ClfpNHGdPQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8Yj92KB/M81I4df/Ie/ef26uMXt+4skJJLbt3K/SgWTYZn8vzz
	u3vxqHxIKHMwrr5PxNDeirz5QEOoS6Q5cylj3TZGqJD6wAPbNbkpFzAD
X-Gm-Gg: AZFdTZd0NurZFu0VSctG2fQZbw2xVzN5YJpdV1XFJajyvdMRw4XumzylHpBgmmuM45k
	0TkaFfDfGTJisDUYakDzKZPqhzD0lNW44qv1EwjQpOd/HVvpZKBUv2EjvMErdr5Pg9etteWz+P8
	2ZtJoD+vfKdsE+3+AypqD+v3Nr0KvUQDHgFIWzf2nmJ5V9wR6wFmKjP2oPV2RnVI76D/r2nxpII
	fHO//pqvvt3G6igkgkmrKqH7HDG9czqiCeOYdlxeBDaQK8Z4AhpG/lfGd5SSguRMwzE6rzxzn1k
	z93hLWFDnsgpu3/jxfztQ4fXr/wpoWx1E+QPd9rRafEPzbVBe3t4fAXPdri2A6DV2nRiogClWDB
	3BTb3D43keQtdpitz80Pa4ULnxqGt9/AdXVcHzv/UB1TLXyRdLv4XSu7XWVI7mtlMQtBlBx8p74
	2WzLThI42agxK10vxf1cfjOCoNGxJUeMUOCb74/M+EZzVrFTJi6JVSM0RYLMn2cLdDbvQgogh61
	Bh4JUR1cn+V1DiE/+oohJ8sw23UUqfxFUQ5m6oz+fd+V/Ej+U+STqwtHSnbjJFlUEmOXEAodDLD
	AlI+5rDqxwznGlkzFr/IEDIAMBaWxr9leuTGuCxl8EoaMg==
X-Received: by 2002:a05:6820:820:b0:71b:cf16:7920 with SMTP id 006d021491bc7-71c621cd67cmr3237618eaf.4.1797138277917;
        Sat, 12 Dec 2026 21:04:37 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5daa0a88sm3766640eaf.3.2026.12.12.21.04.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 21:04:36 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: [PATCH v4 18/22] ALSA: usb-audio: Give the Audient iD14 MkI its own mixer map
Date: Sat, 12 Dec 2026 23:03:30 -0600
Message-ID: <20261213050334.4145299-19-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261213050334.4145299-1-mrwillporter@gmail.com>
References: <20261213050334.4145299-1-mrwillporter@gmail.com>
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

The iD14 MkI (2708:0002) and MkII (2708:0008) share audient_id14_map.
Later commits add MkI vendor controls that replace some of the generic
MkI controls. The MkII keeps the generic controls. Give the MkI its own
copy of the map.

No functional change.

Tested-by: Christian Ruppert <arc@gmx.li>
Acked-by: Christian Ruppert <arc@gmx.li>
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_maps.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/sound/usb/mixer_maps.c b/sound/usb/mixer_maps.c
index a34ed97d0f15d..fb659d7601e70 100644
--- a/sound/usb/mixer_maps.c
+++ b/sound/usb/mixer_maps.c
@@ -540,6 +540,12 @@ static const struct usbmix_name_map audient_id14_map[] = {
 	{}
 };
 
+/* Audient iD14 MkI: model-specific control map. */
+static const struct usbmix_name_map audient_id14_mk1_map[] = {
+	{ 12, "Monitor Mix Playback" },	/* FU, partial coverage */
+	{}
+};
+
 /*
  * Audient iD24: feature unit 12 ("Speaker Playback Volume") sits in the
  * monitor-mixer branch and does not apply volume to all of its channels;
@@ -674,7 +680,7 @@ static const struct usbmix_ctl_map usbmix_ctl_maps[] = {
 	{
 		/* Audient iD14 MkI */
 		.id = USB_ID(0x2708, 0x0002),
-		.map = audient_id14_map,
+		.map = audient_id14_mk1_map,
 	},
 	{
 		/* Audient EVO4 MkI */
-- 
2.47.3

