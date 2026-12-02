Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796242250;
	b=4omeW6JuHBvMCjupv8/SCcOQD7N224BbVkWDkV5PoQAZnBHeNqALI3sXmxJcG6/imXTA
	 QR9fyueL7d33Y3rCKV81fGTsO/obMMvzH1w0l2VRPhHcrgY/Lxek6hJsflxbfjp5cv7KZ
	 aUgV0b/znl7Fh8E5ItlysJ+4BQglJSzz0VSTCqEEYqDzRhs3i0V3HsBHaTC5JhPdyzgyh
	 LywLyWqBD2LW3oMk6GRZRzoYdLcd6Stm10oxfU3LIVvscvdFTp4o0gZSRXwp8inMa9lJR
	 A2MMKfe/W7IojN/3CeMGlHaGCBgBcAwzuMuC3R0dD9Y3AAvjvy02vQtQMXHMVlCSxlA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796242250;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:X-Mailer:
	 In-Reply-To:References:MIME-Version:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=tC5SXTNQbIU5RYr2OAfeEzN92ta/GEFqRGolJ1hGRto=;
	b=iQBlwf+XqL2zKILQOZkQ3Nyvyh6bDHC6xBzslKwYSCMQDmAEuZ5vu7RA0K7tQ0BI8ehc
	 WKkcQgl0z08vO9zkn608B5rxWL965g/glqO99JsJVR0VRxpVy51dRou36qRMldKy9jE60
	 hcHe+yM7rsknDFz8zFMdFhiKePlPnPksdM7rui8IeV6J6ckRgeerkGSPEB4qV34saSAV5
	 TrL5cNHSkWo4wzWttrTxacVAKylCA+GaOyw/c0lBpq0MGdLZfCcKlox/51aGQw2NsQSnN
	 RuGHbDVa3YpEeI/T9W9JRQ5BCQYAa+sg53wm7ICgnw1zx35Za9RxLDUl/cWCZGgS9mQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SKcSC23P;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AE3D606A337
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 20:10:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AE3D606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SKcSC23P
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b4c2da74c0so89137957b3.1
        for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 12:10:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796242249; cv=none;
        d=google.com; s=arc-20260327;
        b=cKFqhfLYAOGTF9OKCxSOjpPwafffADqJ3jKxup5Z+RKsuBqmf4jDu6Z6lvTc06m1c/
         fEAQEAUAEsklvUkw767/iQ/fCktsTODDA6dwjjK9ZXTqHNUexv9Yw1xG1iMlCfelrGp+
         c1tHTsDD9RUr2XBZm69tJSr+QC1LowrgrP0kfOWXjiqEoRVGDdwuvuD18TiLqtH6L4Og
         RkYN/5dsFBhti+a7V7zFxQSUKHZXgj9shbcZjMm6mr9eHaJK4bndMKdvZGVs/tDGu+bL
         x9ZI5rUxU60LRvkMkUO+ar2BY1ZRT2BK5BgMzjwUxgL7hz1X9GkIvzYjKV/Vwt9PmMX6
         psJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=tC5SXTNQbIU5RYr2OAfeEzN92ta/GEFqRGolJ1hGRto=;
        fh=19Akz65t5ptRkyug5BwWDBMK5sSsoxD0Ah3S1gvzmL0=;
        b=RN8E3VYxbZJ2XVhfWbcym4Kk/w4D6BNBcyQ3QYanzapto3CRL2ZPHPz4FmQ81CcF5d
         cPnsSb10RSV4KFtQqyiW0PPd+452mh1oQwzRAo2K4KQ+mBqPfyKgIKk1E+ZBxurYsdO2
         YN1gJMBb9KbiKiQBPII1qEH0hPITxTt95ZKm810kgy1rv0muNWjbTnmnHYftrR2N2rsE
         5Npib9Iw2csveppiK4hKQOJFmvNy0voLXbD654n29zt1WqT0JDCjNc4P9miq2ITYFmLS
         7ikHPRjcsTljFrahi6eBwAQ68HXpup2qnCZQA3euVeprucVFOiHAWJYtIDce6J5z1IGO
         sAYQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796242248; x=1796847048; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tC5SXTNQbIU5RYr2OAfeEzN92ta/GEFqRGolJ1hGRto=;
        b=SKcSC23P7ujogoPrQbVDMDyVh4skZ7s3K9NWbDuociklGmCympWEnKKSoSstBjLjio
         V7xE85PkjoULEx4dr/h2Vh/GXzYnUMFaqe8LOkEhV1FfGDG2qEWGh5QcaqS1VYOF+GAH
         Inl1X1RppGd0Pk7V7Crn7RMivd5cm803+6FPNY4anUD+tg+pp4PDcb1px+mwsKwqqzsL
         ju6VXLdh3wLV6mMaEBjS9AvT6sVwjeSvzIPn5ihgsMHizrhX3abuDgU6E7XgtciOTZIU
         yy90pToMGE0YYE2v0PUHJDUngM4mq/4WFq47dwnIo5ioBUpAQku+M7b2sCKG9sL8m5xZ
         rdgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796242249; x=1796847049;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tC5SXTNQbIU5RYr2OAfeEzN92ta/GEFqRGolJ1hGRto=;
        b=uU4dGBYb4fL9OCjZcNWzNGQkJ/U63PZB5xZbrWQMLLeoAFg0vdws1ytOFaG6VaU7SB
         sIhVW+jJREW2c2agQ/4UcDqQTnh7Y4wblHizpulYe5a/hr54T9/7KN1VRf3MSLZz+bRT
         19Kcf0xHkYJjxL9OFZL2eR6XwBsleJOOfzqgcrU4scnJkKZW8FavAP5Sx4U3hYci6M1a
         w6sr5C1g3bC9fU1oBdrhB014sBWlTGKKasJaKz1JtF1Nrj6qQ9S+ZNiG0sDPjfnPFUfP
         m94YShcpTiivtDLuntVk9hmQTGZwPUCOk7hMt5fHUNt23AYLweKAwyeiOlBjeqAyxbo8
         Y/Ng==
X-Gm-Message-State: APuU4Z9GE4dQedHgoL5i0VVRe6EnHPeN2JAYdW4HjQ9yCIyKhcXvPSiq
	1y5S7lml5wZ18lVXSC+SMO5tbBnsNlFZno/IRyAWzTGN44hcHFwcWOWatsJwxeCa37tMDdd7p0P
	Mv/ShbSasXi1qf4JioUhR6qjVA0Mq7J8=
X-Gm-Gg: AZFdTZd9Fj6jQGOrJpyQzIL+qaC0qendL0ZOdvSPDQIwud5coIYMvZF1Bvju49phBeW
	6lReLGGiPH5iUNZbqV6VKWRxHV4pZ98LdNReut6HNT/+wQFOedMLNarsGQchGpqW83yjtyDXglr
	kW9hHq3ybOdTLsr5J4VeZ09P04HEyMsRyxEfoDU0dzgfzbru6VXxiuIUSG/5Oa4LLD1RaOjni4y
	3tJpiZP6AXiJc18pbUv4rwbU3kdYHUUW3sHe15gvIE+dvilhKt27A+DF5fg32Vvs8liHCKA7cwG
	quUCaQgk4EkpZkidlOdrIaaCK8qbaTUrXhUvTPDPSQgV6XtlM2YCYktM3+D1UoRGsWdeBwY/W+N
	DQLtQ1Onf7SimuG9wUhgVWGaCpJ9fGvPsi1Gu
X-Received: by 2002:a05:690c:650c:b0:8b3:37e3:7515 with SMTP id
 00721157ae682-8b52050fe7dmr143349767b3.67.1796242248491; Wed, 02 Dec 2026
 12:10:48 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 14:10:46 -0600
From: =?UTF-8?B?6Zmz44OB44Kn44Oz?= <a18165943161@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202201035.40454-1-a18165943161@gmail.com>
References: <20261202201035.40454-1-a18165943161@gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 2 Dec 2026 14:10:46 -0600
X-Gm-Features: Aa3M54q1Z5RmYuJOskAKvufChZlfvvmoNqKQ1zmaxEAxLx9UkbjeSQ4h4UeMWpM
Message-ID: <CA+gYdc1f2kQTkhwYSee17JCg=Suqj58TH84FhWqrnSbsyvXM9A@mail.gmail.com>
Subject: [PATCH 4/5] ASoC: amd: yc: refuse the ACP function when no DMIC is wired
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Mario Limonciello <superm1@kernel.org>, MuXian Chen <a18165943161@gmail.com>
Content-Type: text/plain; charset="UTF-8"

An ACP6x function is present on every Yellow Carp platform, including
boards where nothing is wired behind it: no DMIC array, no I2S codec
and no SoundWire peripheral.  Firmware does not say so.  The ACPI node
carries no consumer description, and the _WOV method on some boards is
a template that unconditionally returns 1, so the driver cannot tell
"present" from "used".

Binding the function on such a board has no upside and a real cost: the
probe path runs acp6x_init() and the runtime suspend path then gates the
audio clock (ACP_CLKMUX_SEL = 0) in acp6x_deinit().  The ACP block
shares that clock domain with the HDA controller on the same PCI
segment, and HDA can end up with

  snd_hda_intel 0000:06:00.6: CORB reset timeout#2, CORBRP = 65535

sometimes without recovering.  This is the regression analysed in the
work item below.

Refuse the device instead, so that nothing is enabled, mapped or
initialized and no register in the shared clock domain is written.  The
PCI core suspends the function after the failed probe, which leaves it
in the state firmware configured.  Boards in the list keep binding and
registering the DMIC card as before.

Link: https://gitlab.freedesktop.org/drm/amd/-/work_items/5529
Tested on a MECHREVO JIAOLONG (rev 0x62): two s2idle cycles, no CORB
errors, onboard HDA and playback unaffected.

Signed-off-by: MuXian Chen <a18165943161@gmail.com>
---
 sound/soc/amd/yc/pci-acp6x.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/sound/soc/amd/yc/pci-acp6x.c b/sound/soc/amd/yc/pci-acp6x.c
index 6398c22d938c..c59ff1d3c2e6 100644
--- a/sound/soc/amd/yc/pci-acp6x.c
+++ b/sound/soc/amd/yc/pci-acp6x.c
@@ -174,6 +174,16 @@ static int snd_acp6x_probe(struct pci_dev *pci,
 		return -ENODEV;
 	}
 	has_dmic = snd_acp6x_platform_has_dmic(pci);
+	if (!has_dmic) {
+		/*
+		 * Nothing consumes the ACP on this board: no DMIC array, no
+		 * I2S codec, no SoundWire peripheral.  Binding the function
+		 * would only invite acp6x_init() and the shared clock gating
+		 * in acp6x_deinit(), so decline the device instead.
+		 */
+		dev_info(&pci->dev, "no ACP consumer, not binding\n");
+		return -ENODEV;
+	}

 	if (pci_enable_device(pci)) {
 		dev_err(&pci->dev, "pci_enable_device failed\n");
@@ -370,7 +380,6 @@ static void snd_acp6x_remove(struct pci_dev *pci)
 	int ret, index;

 	adata = pci_get_drvdata(pci);
-
 	/* Stop the shared IRQ before the platform devices it dereferences
 	 * are unregistered.
 	 */
-- 
2.56.1
