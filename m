Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575584;
	b=uBSCpu/NXtXe9AnKOuceYfxbQ33aAg094ywntW/SkYVlXTD7CQZ1CFuc/cWCEKx2CUEQ
	 jA6FNbg58D7hDQo511s6xmZihFkA5tEudpVkg4Cox6P0sLWeMUISDX3YTZJkTCClAo18K
	 0Kz+20TVpm2suQPFCmim/oBI93lRXcqSadvHYqgYdIVbYJu8azbX9+Va5Ud0cIUoxXiqV
	 OsIGgEPKQGQ3ouNTBLS1Cw86ElterRtsF7hOiUqaxU82bTGZlu2sYb4KLovixPNJ59X31
	 A3vMUAQ8+HnvYbvfPvc1ivsXqd+gaKQsFFmz7V+y6qfZIJvfhPe9LMPwHsfUwQm2Xhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575584;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=odNXaPZ4Asw4kkaQbFAKAmp65Ukmh5UkC3mU0mEIyRY=;
	b=M9l3fw8t9ZGzeA2glTK3swr3uItfbyS+o59Mk4FFaWdqc5mMjRhVsXZoB0m3scKp3Agf
	 ovjhgzd+cYvw6dEqhCQz6SM8YimQlP40hHs6hd7aD/gSJcSk6qHy/JghO/KiFmSouuEPJ
	 aACBExyJxadc0v+u3B2UeDovtB+QI2lC21mliqpQNCMwQvPkSZPW2BjRI/1uDbRqWadP4
	 DHU7K01ptz4YlnMxzj6OAxWz/O8QjpyHSWCxvA3W/UnSYoJml3BFzpe/alKcuDXVPKO1c
	 yz9TAUv38LGvmVS4kyM2HwLH98rgyXJi25XsaE9/WA+NdbVrQ5SisI5ZsOmDNffW+Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BY3uXW6s;
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D008606A333
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 16:46:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D008606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BY3uXW6s
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-70b875f6f13so2192615eaf.0
        for <linux-sound@vger.kernel.org>; Sun, 06 Dec 2026 08:46:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575583; x=1797180383; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=odNXaPZ4Asw4kkaQbFAKAmp65Ukmh5UkC3mU0mEIyRY=;
        b=BY3uXW6s1JWRtPD1tSv4M5MX7de4Od0K/YssVfmZAIlcQB+NQir83fqVPRUvc4kV+i
         YDMh/F53buHSNjH667HPGztgj8Jz3Kh0utpTConDk6Nk7p0pYPzkAm/7EmifNEj3w/lc
         2R5qVBKFbeT40CfyY777FyU7LWBlo5xs/eusQbKmHw+WdZJjFxXI9jLxBQzo+iNS0c4g
         Pl80V5WmyflJb48+apBy8d4bczNz74DG/bjPMXpb7StT5m5/kJpnxv1gy/MbRmybLpkK
         Ynn5e6ZF++0lmHmw4VY7ELdFOvY0L3doPe2aznlC5iK/nNI8+B/DKSw9XNOs+eWTkdvs
         e/4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575583; x=1797180383;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=odNXaPZ4Asw4kkaQbFAKAmp65Ukmh5UkC3mU0mEIyRY=;
        b=0JfNaa1KneW3X7EMwArReCZDEcYEthzFA5JvtTPBYG8GiiFZwueUbliN8ywmUIrG1Q
         7QEKnqWVLB2Qkl0Q8CbOCmEf1uKKJLxnGDOFM6OOOjAKxulCqK+clUK1awX2YHObM/nk
         3+seoc/KYYJaf+hyWA5X7QVlKp6AK2bSTbNMIHkLmzbXuTIqyimC9rugoHTYPH/XuQ8m
         F39Cpg6nzL0ec7uASkHCY8ktQIz8Nm+bdhiN7bDGrqHS6mmKAYMaILSK3p/Cb9P+h4Yl
         EVJaeGq0UL8sgAk4xFNhwHyw5W4iMcWHM9zKsBcyjc3SeW9IgepN3R0kvRRXIVDfPsIo
         Eqcw==
X-Forwarded-Encrypted: i=1; AL+hErER4MX9xrXXcZInBCv7uA9D77mMl8C6kOyB4TiLR+Y1hX7tCyCayomNEurYXXbXoQbDsISP3temua1srw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+JFNuxfIrOZj2iD8YJpqMuHCUOgGrMJS81dHLI2WhiJkQJ9Thv
	F9bW6KYNryt8LsyoJleL2ztCV4Iz4adYpr/PCnFR4JYHnlQPqO4cXN9v
X-Gm-Gg: AZFdTZevDciNB0aZW7HQJdeLAMKH2fbaBXeJgRTXDj2jk/G9W82eRC8Q+YDu0JACOGi
	bTSey0m4t/3BJnV3n3AOSvcaPBxJxmzWguscLWvx8SRXVUQFFkU00Izp0YE+gohrcV1uivxZPTn
	NipTLoWX0BllOKy3czWTXv0WiY7F7qK0W3U0P3o6NlqicCzwJY1UJnqEwHRtjKNBepdtnKIvOL/
	ENuAuOV3gRqaq/beT6gBHQi4cy+eHaDCzUeMAxt77FXk/Q8NmLc3Pv0I/MyaYXbGK8M7cW00XSK
	C0vV3P6jX9n06A5QJ90TgNOOwLMN4XMZztACWf5dnmGNYUM06Dfb1LkS/ASBIzv5x2o7wByXHzy
	7beGY1QIkyxiLbBUlU/1XlhnCcr5cVDEjMA+Q8qymu0TBf2RgIujam2f0CM7sxzVpHQ78n2rVGt
	Yq3Cpv2FXC6yYxPYA5+uvdgxb8TQKny1VUHWvOFGqRDvEGBU5godbYw9FFYIZ1WC+NWKb5GNBI8
	xtV9P5gHNAdTU0z1/cnIpScFgCkEx3xK6WYbnMRXzurkByQirU2U/XJIRZhi7OSUU27o/8tUYnn
	Y+zRv+imYdbWcfgNgVOGfOjHv6dUUjQM3GPCU/T+nBlxuZg=
X-Received: by 2002:a05:6820:8594:20b0:700:52ae:7e48 with SMTP id 006d021491bc7-71bf206bc74mr4445113eaf.47.1796575583116;
        Sun, 06 Dec 2026 08:46:23 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fc6d4sm7949782a34.11.2026.12.06.08.46.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:46:21 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: [PATCH v3 01/21] ALSA: mixer_evo: Remove double end marker device list
Date: Sun,  6 Dec 2026 10:45:45 -0600
Message-ID: <20261206164605.3509988-2-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206164605.3509988-1-mrwillporter@gmail.com>
References: <20261206164605.3509988-1-mrwillporter@gmail.com>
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

