Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796483962;
	b=mwuZAw/LCJzBgfRLgj13/7n7MQ+hiH/XtqvO3SrNByv1g3ENNt2QaCEeerCeFX7o2DJH
	 UKON1s71kZIgGfYoFwTGNfRhHZpt1ra9LWxJOadnSIvt1oL4q47L4XcFCkhGpwnhy+62G
	 ZBmaYvXTWoNzezeylYKqA92FuPtyL1V8/dK88fN1C2j8gJ/CRAT1MHyypYAiAxM8xGwEu
	 doIWv0F1p91cSaNdstZlBzeWL4w7s6iS34LprujR4ZUr+PLPcykRoZsIZphz1uGZvMOHz
	 zbKn1D9Wp3GBUfEp635uMfznTfnPuceuTAkzXjMrQcjmhiBPyGR4iKwCzUoFSLF19EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796483962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3dgbfZ1kKoR3vSYm8uxIzFMd99ZD8GYgMESz47R4moI=;
	b=TfIp8dgvrRnpKqP63EmNPXlQbSWrKA8w92gikL1n87N436Jl8C79q53skBOQvfJG7a05
	 MyrERr8sFX78XZdi3HJ83Wqiu2cyRDRPtCf5ta0yK5yzVSdtWX3gEap5EeOWhmt1VKGqY
	 09sIqnhoc/4tVFw6JDQiXyq/p/HHfWut560UhPW74GgavJa9rzWZXZMBnrCLvyGItJ8mz
	 GR/qeztAR4muJd/B3PFM7yX5AVOkQ04IWV/0r6jLeZyIANsjaZrgnDGnXystQwNm3OWIc
	 C54BuIUYvW93zcBEfwYx3rDMlqNso7lJeoiji+wbSqu465RsNTVsBDQFBn3i5Ksl1vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VSo2hjzF;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49A02606A32F
	for <linux-sound@vger.kernel.org>; Sat,  5 Dec 2026 15:19:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49A02606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VSo2hjzF
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1a2761c69fbso4473580c88.0
        for <linux-sound@vger.kernel.org>; Sat, 05 Dec 2026 07:19:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796483961; x=1797088761; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3dgbfZ1kKoR3vSYm8uxIzFMd99ZD8GYgMESz47R4moI=;
        b=VSo2hjzFnx0yi9eZcPwBQu8Mc8h1OBjaXNrx0MMndTnrb+S5qZPoa/YXFX596tdpj3
         MBEAeWbbcwn29rEe3M0NV2sVwWH3pFWEji3vmZ1Enl1YYgP1U0oiFdYv3Ks93kcZt1gZ
         ux8wG04W0z8zvO5gGOWMZhKScCAfGDHW8dYB86+DUHj0CyUjLEIH44I+MDYGC4oZ+AS4
         iFw/fa9bMvAAICaH2cOw7vJ3S19/45cFKzxyc0q4LBu3/xHsVXibm3mxqV23QCs9k7m1
         X7ywqT9qQb53rXhzHDBc1qGytWXVO3mDWVWgYiVLLqd+2jyQdIqADNJLlVBanqNKgSVl
         5GBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796483961; x=1797088761;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3dgbfZ1kKoR3vSYm8uxIzFMd99ZD8GYgMESz47R4moI=;
        b=AwDdIfPpA9Jng6Tu7ljov326gRXU8k07P1uEJYhPNP2Y2aT2sQuskjWrCZ5khUbB0n
         Kxxhu/ATXJttfl2Wb1iJJua4C6vSOLIABfHgWdkxw2jVS8geou4WLqpYxxdT/WXplI+/
         9ME4uMjn4Ci5JUaMXc0hhmAuCk1mN12M4+UAk/eR1pqdFv1ylh0OmqQBMo7rQjeqvX1p
         1RbnFgjkpfnPyPRdy4VIMdxlMT6C0ldBziS04k7D4ytgdDg69pLy0VTqP+JLCa+YqNFu
         PV+sr9fVHg959BjxBY0z56F6u8pxAssX9qjsC3shuhvgf8q3MlAcZ5xIJ6tJIGjrCGql
         qd8Q==
X-Forwarded-Encrypted: i=1; AL+hErETRBfU+3t29vKuAQHzPCKkrQ+F7uF8z+i1j1QIR3bXCL/N1NM2NjVXZIISAmgYAsBRNKZtjBCziKlxzw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+z2amtbXIpRVL8x4jwOuefRk2K+8a23k20wYs6q3qH4oF3jbmr
	YIm+C4VoB3xBuvCP2l2noGSqNieX8uQtpI8Q/iWEDumPGZz1ZPRTndrS
X-Gm-Gg: AZFdTZcP2P7xmu2Z1GdR9eWHJXZGBfTvkczkzm1AswpvxSDXd3KPCcKbTOw6Pyi+M0R
	TQGNBBMu1PYfFAv99QMYv3MzT4RRyBko6uDGhsrPrzLtGC2sZu7HwAKb+vKMEqmZbciHHr0wfoW
	o4uRu/whSjl7Ht4nUeDeOZRAWLfSNClwg6ZdzrIENPLnGKGTWk5r3Z1+oZldlan2WWE9egUSwYR
	7bahuGfZYy1gvpfBORIPDktnjKCggSR+X3r2dlBsHQrJKRVwBkFUrROYGiI00OTJdIJWYWPM880
	sjcORADJw7B0Zz7Dan+TboWGSf4maNepWr5Ipr7qPnvHGMvLw9tOzzbnL8qKbO5inoQWecLekQS
	723jlvJZ7hswKF4fs0VESssnjLAzjTQE594JcLJDnGn/VR5g1YMSw6GXg4Rlax5auRWwkNIIMWG
	vfOvyuIMfok4M/tijJmEZeDF2uKKewSRjYOyUPyXeVyxitWcN0UER/i5btDn1Jo6ZIuvtmdblBd
	BkIIuLegniZHc2/fzJHzSw6PRb7euXhYrAmd0hW1fWuz/n4YNygEYyfeHZuRAZM4mRgvsYGtaYl
	NXsLwl2Pj2iOyXPF1DVZeNW1jmRFjZcVtw1Fi3c63iJY/Ea+ikHq1rj9/QwWhGdUcXhs2aDU
X-Received: by 2002:a05:701b:2704:b0:167:d73a:e994 with SMTP id a92af1059eb24-1b5d70e916fmr5321680c88.24.1796483961067;
        Sat, 05 Dec 2026 07:19:21 -0800 (PST)
Received: from localhost.localdomain ([103.178.204.68])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d646ce0fsm16292461c88.12.2026.12.05.07.19.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 07:19:20 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: sreekuttan2156239@gmail.com,
	perex@perex.cz,
	tiwai@suse.de
Cc: linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org
Subject: [PATCH v2] ALSA: hda: intel: Validate master count before creating link mask
Date: Sat,  5 Dec 2026 15:18:40 +0000
Message-ID: <20261205151840.2821-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205143113.2888-1-sreekuttan2156239@gmail.com>
References: <20261205143113.2888-1-sreekuttan2156239@gmail.com>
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

The driver uses GENMASK(count - 1, 0) to create the link
mask from the mipi-sdw-master-count ACPI property.

However, the link mask is created before validating the
master count. If firmware reports a count of zero, the
unsigned subtraction count - 1 underflows. If the count
exceeds SDW_INTEL_MAX_LINKS, an invalid link mask may
be generated.

Move link mask creation after the existing count checks
to ensure the count is valid before calling GENMASK().

Fixes: 71dce222d586 ("ALSA/hda: intel-sdw-acpi: add support for sdw-manager-list property read")
Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
---
v2:
 - Move GENMASK() after the existing master count validation.
 - Avoid duplicate count checks and preserve existing error
   handling.
 - Add Fixes trailer.

 sound/hda/core/intel-sdw-acpi.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/sound/hda/core/intel-sdw-acpi.c b/sound/hda/core/intel-sdw-acpi.c
index d3511135f7d3..c38e956d4643 100644
--- a/sound/hda/core/intel-sdw-acpi.c
+++ b/sound/hda/core/intel-sdw-acpi.c
@@ -62,6 +62,7 @@ sdw_intel_scan_controller(struct sdw_intel_acpi_info *info)
 	u32 count;
 	u32 tmp;
 	int ret;
+	bool use_master_count = false;
 
 	if (!adev)
 		return -EINVAL;
@@ -90,7 +91,8 @@ sdw_intel_scan_controller(struct sdw_intel_acpi_info *info)
 				ret);
 			return ret;
 		}
-		list = GENMASK(count - 1, 0);
+		use_master_count = true;
+
 	} else {
 		list = tmp;
 		count = hweight32(list);
@@ -98,7 +100,7 @@ sdw_intel_scan_controller(struct sdw_intel_acpi_info *info)
 
 	/* Check count is within bounds */
 	if (count > SDW_INTEL_MAX_LINKS) {
-		dev_err(&adev->dev, "Link count %d exceeds max %d\n",
+		dev_err(&adev->dev, "Link count %u exceeds max %d\n",
 			count, SDW_INTEL_MAX_LINKS);
 		return -EINVAL;
 	}
@@ -107,7 +109,11 @@ sdw_intel_scan_controller(struct sdw_intel_acpi_info *info)
 		dev_warn(&adev->dev, "No SoundWire links detected\n");
 		return -EINVAL;
 	}
-	dev_dbg(&adev->dev, "ACPI reports %d SDW Link devices\n", count);
+
+	if (use_master_count)
+		list = GENMASK(count - 1, 0);
+
+	dev_dbg(&adev->dev, "ACPI reports %u SDW Link devices\n", count);
 
 	info->count = count;
 	info->link_mask = 0;
-- 
2.55.0

