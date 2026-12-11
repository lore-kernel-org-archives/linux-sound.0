Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797031815;
	b=GkL3SaG4OWQ1ri6D7OkqRKD2/AQ3qph8pN9ATq2eBvervz4a/8BCGDq+MoTkNz9VAP7Q
	 Y72r/J2Zhe4a5cUxcTNiW2B8FZLqyVFlXSt7nTncTQN4piXBytn8qLqtpVwxeaOsuVj5U
	 d/Wx+LJrvS3InA4moe7abi9wbE8jHOcQGBGvTYYAO4ElBmzYEPTbu5xTY+TNbsopVbu6y
	 ONbXE2ehMJsZ0/yV4Qb97uJEK3/Tg8AUdD0NCKZmc5cN6aWHrhjaCDbWkUVk6NCNhseKi
	 DncFiKjwm0xG3NRh3JIVtV7TCnXdJpk8srONqifO+NQup7uHaK/2kcCgMADoWO+YR0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797031815;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:MIME-Version:
	 X-Received:Received:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=yABWsTTeZSqFY+q5ciu/UDkdnOW8RFvlJ+jWw4sqjyc=;
	b=oPl/jyCFWhKq70ERQfM+DroeZwl/rSKSqJK6Wkh1p9gWcE3JpFH/0hPQH9lFi/tGKK0W
	 ZXdCUG1ZW52BuKcUfWOxap3dfP32+/zPNE6MPb7N+WULQFe2DquUFNLSNuDdENnsbQeVQ
	 6PUbwCpye7TiUIDBgVdud1O3JqKN9/9FH1WqmKFknV4Hk9cJqFOrn/EWlQGnV7gwjc89F
	 dbOrLB1TsC1Os+X3vb5DRvXH7+amWmEsn8rfY8td1vp6K53ksGY+MuIPZnIK6ZfFci+lO
	 gcrIYoE9hoy26F8O4bYI+wDFLivWkCJEUk2cz18WyWNuZG2ziLlz+Rwex2d4+zQ2FEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nX+jAkJk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CD94606A31D
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 23:30:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CD94606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nX+jAkJk
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-677d35fd1d2so1629275d50.1
        for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 15:30:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797031814; cv=none;
        d=google.com; s=arc-20260327;
        b=el+5q+7ovauqj44GprTz11rj2YXW5VeczmnFUl1gnK3hpEaoDx2HVb7N5vFb7wShdM
         h318HaF20RsLtapU/46l9ppAIz62wNrihZzmZI4vENdKuHJv3JixI5IIfqJ/1CevnIfn
         vEjlNKl6p/k8KSF2n2rrJVsGGiqQyGhbb4vmaEbl2P5cWkXfPNSdzm6/5E17RNNEeI6m
         PbUO15I9/iKVmEdEyHCxA3qGLFRQRE38KrYHQOiU6t+o4CnPBXFAXA6Z5s48zOF35kzX
         68LSc/9d4LJ44aE3A4eViAn+4R8JJXqsEh7DMpJCbkM5V+iBZJX0m0Gy3HUPlOrE7y0X
         4leg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=yABWsTTeZSqFY+q5ciu/UDkdnOW8RFvlJ+jWw4sqjyc=;
        fh=ikFOYs7xly9k7fvPjYJQ68Sc8ee3AfKkQV3kfaFJfHY=;
        b=ldT+O5zSKZsS5zkp0LPlf60jTTqy93M+w/1wG9dKjrgxBnCSLBdYImBlB1fyEWx2mb
         +S1Q8QoEA1SFLjIeesbbOhljFGiDwQSr0YvwQIH/YzqE3j+tVJbT+yRntv16DF6fIaTK
         tHJchByYtvldJ6GkJtbCC1FDwX7U3+DyLTxvbTX/bcuvpK8Rdl0uyy4fJvjhOmWwhoc/
         b4GtXkl/7TBCXV258YLs1bbQ0/xG/pnw6AfaTpe0wzmIsxyZTYwqqaXGtr0syU8HCafH
         0OTmUKKwx21UVz+pNRP/A47eeRXBWMXX3UwmhEDgbFMeR7pUV35+55RyjWj0NellN2fo
         7EiA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797031814; x=1797636614; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yABWsTTeZSqFY+q5ciu/UDkdnOW8RFvlJ+jWw4sqjyc=;
        b=nX+jAkJkssR08WdHRfmCueCyZN79/Fwl6ifL1WOzrXZhBGz1M3qYu2ku2T0Ckp2vXA
         XofMO5gMiVK5Xjb6rxDunrvA4SmnljO4sKIR6hOa6AVW1mMFhN5cXeIEoXusNpP/eS9r
         BNyRbnAOdL0wN9vF1dgvrG/Uvx0PZ5+NOn81XEugjY6oeah9IveIFGSva53JodhBS9xE
         aw0NXYLMR5WxMTFgNBDFwwADNcGnD/mzFJ4aG5PsDsjTL8HPxfo2AU8MNMZs5MDZti7z
         ofI93AiqA+6PL7APGhJC1cTvY0g/VKT7ZRSY3jxm3H0guT/Id57k5wbySXA8oVFUmpeT
         Ow1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797031814; x=1797636614;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yABWsTTeZSqFY+q5ciu/UDkdnOW8RFvlJ+jWw4sqjyc=;
        b=UnxurMQYwiz4f5i02kOZXzgSz9IgTKNfqjQmzfAxMaEPbaZp2JnXslYjGBSrs6Ftj3
         wat6JIen1p6txoO+/EHR/lGKIe92c4oI1MkMGVkTyJQVLOyhG3xHQq1s+Bz8R/Mt4nwz
         I4SCQ7eQ4eUWJB+7PrM7O8VzRus7lApLZbtuoLojXNJ0JEOTIw0Q2POB8knqZC4cPnFD
         c0K6vJfRhrCGGBqF7GDqPfNAJQXyQwHYfO/fMNsSmzeEntSv4n7PhLMyhLemwlpz0vAg
         I6n0Z3Qk/2hEi3vPw2j213PROwDA4RcodG8JtwoomA6G2JHFrdNORUcxzwdIq+u4hata
         ZtLA==
X-Forwarded-Encrypted: i=1; AL+hErFNXtrGQJYty6lGQsQbRYQtiWEZraYsrd+pITs2mTc15VEZsOa5WBcin5kPXTJHEoJuK9xhlHNV06I3bA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFPkYyBXknwQ5nFsEL8+AnN2wXJTww7Ccv41TVNoS5UfB5QqXyU
	C+Jq1uJtJk8z6o2X411RKJg9ztbcIokNYGC1jQrJpJP0jlf8lcv0NuBRsTxheAo3lM2zh7F9Xcx
	qU+5YXePqb+xrXIW0y/HweMNmCF6qhHY=
X-Gm-Gg: AZFdTZco44D4YTYc7QaI9TxR7LiWxJbLv53AFRUoUcKZFh0dK9aF8tFtngcmPQbsW6p
	hFP61YI6WvwM640oTxbJeDk/GcW8r1lnphkqPSrUGkeeemChx2bddsE41kPhmuUG3I7aXe0FIdS
	Oj/+U2P1rJFBpgMtzEeTm98CFFrp4O+5mdhDTTftmFvOHBpuIn7iTwN9kJao84W7MLQHTMMxFNR
	ZvJZHcZxHiNWWbfu/0omWaBptgaT85LY3wazAPokbnRvYFAxJgPqeSmeRIaCpT/7Siolhy+TTRL
	QxEr1UJe4GTtKsz+mwM0eSpT8SrEtWIs8EKh3fwzwAT3xAaulWHF/fkfqawRxMjEdCuVbvLT+aj
	YBbE09hBR8x86K5HBEaO2oYfx1vpEixYKATNjKlNS/jCtW1QBgE7EROvY12n+aFPAo+aORc36IN
	Ri
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:690e:1489:b0:67d:9fef:d61a with SMTP id
 956f58d0204a3-6804fee071emr2271380d50.8.1797031813804; Fri, 11 Dec 2026
 15:30:13 -0800 (PST)
Received: from 138594053405 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 11 Dec 2026 18:30:12 -0500
From: Otto Corley <otto.corleyiv@gmail.com>
Date: Fri, 11 Dec 2026 18:30:12 -0500
X-Gm-Features: Aa3M54pBQJ-KBQkKugn0hH82B35by-NRETYYvut2pCz8t8l9jW--H3EaA-Vv7zI
Message-ID: <CAMfySaFu-fppGfQL8P47P=Xo5MQaXXREkzQUa5J2CbOu5oTvjA@mail.gmail.com>
Subject: [PATCH] soundwire: dmi-quirks: add ADR remap for Surface Laptop 7
 (Intel, SKU 2108)
To: vkoul@kernel.org, yung-chuan.liao@linux.intel.com
Cc: pierre-louis.bossart@linux.dev, linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The Microsoft Surface Laptop 7th Edition with Intel (SKU
Surface_Laptop_7th_Edition_With_Intel_For_Business_2108) describes its
single physical RT1320 amplifier twice on link 0, as two _ADR entries
differing only in SDCA class id and sharing the same unique id. Only
the class 1 entry enumerates; the class 0 entry is a ghost whose
SmartMic endpoint collides with the real one, so sof_sdw fails to
probe with a duplicate SDW0-Capture-SmartMic stream (-EEXIST) and no
sound card registers.

Mirror the existing Surface Pro 11 (Intel) remap (commit
d32e04c05234) for the SKU of this model: remap the ghost _ADR
0x000030025d132000 to 0.

Tested on a Surface Laptop for Business 7th Edition with Intel
(SKU 2108) with a 7.3-based kernel: the ghost device no longer
enumerates, the sof-soundwire card registers, and Speaker,
Headphones, HDMI and Mic all work.

Signed-off-by: Otto Corley <otto.corleyiv@gmail.com>
---
--- a/drivers/soundwire/dmi-quirks.c
+++ b/drivers/soundwire/dmi-quirks.c
@@ -111,6 +111,23 @@
 	{}
 };

+/*
+ * The Microsoft Surface Laptop 7th Edition with Intel describes its single
+ * physical RT1320 amplifier twice on link 0, as two _ADR entries differing
+ * only in SDCA class id and sharing the same unique id. Only the class 1
+ * entry enumerates; the class 0 entry is a ghost. Mirrors the upstream
+ * Surface Pro 11 (Intel) entry (commit d32e04c05234), keyed on this model's
+ * product SKU.
+ */
+static const struct adr_remap microsoft_sl7_intel[] = {
+	/* ghost rt1320 on link0 */
+	{
+		0x000030025d132000ull,
+		0x0000000000000000ull
+	},
+	{}
+};
+
 static const struct dmi_system_id adr_remap_quirk_table[] = {
 	/* TGL devices */
 	{
@@ -235,6 +252,15 @@
 		},
 		.driver_data = (void *)ghost_realtek,
 	},
+	/* LNL devices */
+	{
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Microsoft Corporation"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_SKU,
+					"Surface_Laptop_7th_Edition_With_Intel_For_Business_2108")
+		},
+		.driver_data = (void *)microsoft_sl7_intel,
+	},
 	{}
 };
