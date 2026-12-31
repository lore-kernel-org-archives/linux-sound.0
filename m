Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798743054;
	b=TUoF6+wkMhdlfpQYdgNFuI5LETVEqsvsrD4biMNNjrkY6ornkfPNwpkPYvyA0HCCRYka
	 4okGi8YWkrquaeLNqx7JUlMDcVGcX1zAzayYO4DIIOedf9jlA5529bEVc5qFd6y1Hijy5
	 Aev3hv0bF4SF3TR1Y8zYUcz0a4nexkWXEmgD3m1yv5cMjSHmDte5u76uJaha7kh9KTyZJ
	 nmX0uAbFHbpZzswA6Pd1cKRVm+3PVtoE7WIMU3OxT/6fnFNdcd0e+uQqTNPqCF/O2/Unw
	 BuLDDVO81yQ2w5BDvTNQHeHLjNl29lWZ2irvfm48wcVqQLD5FllTyLogWy/Yakoymcw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798743054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=I4ZzW3ejmCn++BYq64w9yY2/5pkgX3T4Pw0sZ+K2zgk=;
	b=gTMFZt7WoWp44b1mz0VRb/HEq8wFKJodoLKHIIW+3toZXfp/+lmLliNGjJELlcHiCPfR
	 8nEZKlEuZNLV/0ox9CyRSvf92RgLvxtHEwfsyknxzXJn/SfUtJi1K2X8g6eW8Zlf+kQLy
	 1Rna8s/FSh1gWXNYyPNs5O96Dd4wtTT+LJz4S2ohxr/zW5dN8o7HobQ3X42eETARyvf/N
	 xqM0mNvHxoCkTNvJbmMCkAJJkEhERQVCJHFupUbbbzN7pGHz1CnSDMRiqSK21sTITQ/Of
	 fAIHh6b+ZF4akMeZvNGr3Y086oQ0Z0oqQG6ir0p0VxpvTtOIcG/BRMyLq+0dE53ockQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vqeaLdbh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 745CD606A31F
	for <linux-sound@vger.kernel.org>; Thu, 31 Dec 2026 18:50:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 745CD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vqeaLdbh
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-6821040f40bso5744700d50.3
        for <linux-sound@vger.kernel.org>; Thu, 31 Dec 2026 10:50:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798743053; cv=none;
        d=google.com; s=arc-20260327;
        b=lUgnP3xuMPQq0qbJwyQeI29ubCWM96Z26cbiW7Og6L82CFpnD8VKdrF7i2RRgoWbaL
         5DFGsMxKA3MBV2hAEqTIo6mDBF0q33y/8M8EcUEq21/PLMIoBXV2BVI1qYjmFI0+2c6D
         FeYzF1vFeiscgruShYAoxegN+cLG3y6UvVz88Wul+jwf7DTv/ycp5Kp74rggdITc/urA
         1jSAyQySFThAbjJ1v5hPb2yr9xzYWyA9gAWnweEhGKhfrYN0abCQv+NkpSbUzDkhZW0W
         MSQHdzmH2TYVOZex5uKxjpJ/5k5ojnQDGadxpbvnf6jPXBaqbZ1xBB8spGBdSMkbQX11
         cyRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=I4ZzW3ejmCn++BYq64w9yY2/5pkgX3T4Pw0sZ+K2zgk=;
        fh=u8e7/+bvqpogc61+SOW6v10G0oSoXfeKGxLeisl5Gks=;
        b=OeyXy9G1ZV+zIK0pugMWbQ+LrYtVGv8L0kWLNsKljAQqJyGB5mqHLirOJiczMeaHD3
         eW/Dgx8ffLD8g72giAKQwxMmfS+HfVd612hcYgzHmRLCFjDnamZ7OPxFBVOw6MGlwsuJ
         zFeFPHVQe4E0hr72PX37WrvUOIZO6t5nXoBXi1dbenLrcTarVuFWLv8dMX8FKCI86C3l
         C7+V/4xSLB7xyW0YFejyJkT011v6H0lui8ZkDChSW3ENgg3UQ2qWT+dO54rAMiAhoVMk
         sBXLz/d8UTXrNL/BsVCjB1t/KLCAiHoT7TTaHSnF3BHDcs2AcoStZNg3/adHSCYQfd2y
         yo3g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798743053; x=1799347853; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I4ZzW3ejmCn++BYq64w9yY2/5pkgX3T4Pw0sZ+K2zgk=;
        b=vqeaLdbh2qAixIlrsJiZ9Yey57KoPviSEvCuoqnjhGGRaKBY8dWBCcDeoHvLGWtx5B
         KIVeHd7WzbicszQ1k27qhMPWFrlxaRgjn+XoREvlO7+KtxZn3RAfYi1TAlv9+5+1O6kh
         08o2JJ3aD8uKpKq0WVpGb151amNzNgzFODZxNvMDyJU3R7Ko47PGlCSqPGRWCD4sXWEx
         yAh+mB0bPpaag9/w5mxAwPwviV0YQhETOrFSzgt91iY6TBVqH1c3gpTCRrMfLVypPnnK
         HpVFXUWHHEVpbCPzO7LAcyYaxnxQGUvLlpi2KbTxa4r/SJ6ON6dVrIDv4R4pbjhBeCC6
         yVQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798743053; x=1799347853;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=I4ZzW3ejmCn++BYq64w9yY2/5pkgX3T4Pw0sZ+K2zgk=;
        b=Eck4p2zn2qa6NvC7ERRa7gpQyfuLTSzfwewpAyGH9LabDmDKfvRGe5eVEvz82MUsds
         JUouRl/Ch68gVD7MhIKuFinCBhQ8VVhvirNxGB9bUWugwBgNbd3fY40PFApDMmqSZ31R
         fOQXxNdp2/SP+S34HkoQXdnGCdhNLeaWBys54CB2+Au61D1+CSYAjAvW2VvH6+/mYG65
         k7l92tazZbpvf9hxcstiHt86ardaEGlZc70agrNtAXP0FAyouhcPPzoHDDIjNqB9ZkCy
         PM57cgrCg5iP4BJ4D4nrVTxvlv1QGSOyycw9W+Ec8puSo+z7OfrMJEA2AW3teLvHfZVX
         402g==
X-Gm-Message-State: AB4q+uHpLDZ3b/FLmqt6kXHKzpw+ly/aCtR1SiJ0h+FFR3OK2KUnDjkC
	F/UjQ/iWlHkODwJ8QaJZqmkjcEa6kzAi2xpzePwYRRqTdeJz0BIea+bByNrgeMwEz9+s5o9Ijvs
	VhkK9bQ171TuYbYvB3ie6DWgQUDSBOQM=
X-Gm-Gg: AZFdTZf8CVJpP+BDK3XOR96ROscZYHyM7NNqYiP8vqxs5jX214rcWdrF5DbiYn5lDMl
	E9r4V/qLjuPr7nrbScBxGEZ/XIRulCVWneKdakRc48W69KVfOHUVO9cu8WrkRlCVGjG4tFihC8R
	8z9zVDaOPLdZpEwsnTudauDVQp2eVzxdXny2Iq2MbWdSJwdrbj+dFzf0gBAPv7/fr/oIIRQ90C2
	XKd3luvWPsHyykQHQy8IzSWp/xWHjBuwhzn3SpUXSnDy7KCRQxTisBGbWkuC5BhfCBnzbArhtCd
	ai7S3DfryRqLI3h7hkhix0IIVAPXXW9O9Xf9jx7vCZ41Wbd9Gf/on4LtXqFd/YFajgqA61SKC38
	DtOnR7lch8bdhK60WrS0FXvZX4ut5AZPTH1IljutmIWiZiNc+k+DYsLZkDw==
X-Received: by 2002:a05:690e:484b:b0:682:88f:132a with SMTP id
 956f58d0204a3-6820e9c50ebmr4036209d50.17.1798743053389; Thu, 31 Dec 2026
 10:50:53 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 31 Dec 2026 10:50:53 -0800
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Yongyin Meng <mengslwyts@gmail.com>
Date: Thu, 31 Dec 2026 10:50:53 -0800
X-Gm-Features: Aa3M54rBFU2ohji8Tmmomm1rGTwhVsq_btN_WXYR_Yc0EPD-MCqLGksZy_VLQbc
Message-ID: <CAGutVTOvK3yiq8vqosqqeqV=8+pEe1Rsu1mbAavjOxQtsy1k1g@mail.gmail.com>
Subject: [PATCH v2] ASoC: codecs: lpass-va-macro: add SM8750 compatible
To: srini@kernel.org, lgirdwood@gmail.com, broonie@kernel.org, perex@perex.cz, 
	tiwai@suse.com
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

SM8750 describes the VA macro with:

  compatible = "qcom,sm8750-lpass-va-macro",
               "qcom,sm8550-lpass-va-macro";

When snd-soc-lpass-va-macro is built as a module, udev matches only the
first compatible in the modalias string, so the driver is never autoloaded
and the sound card remains deferred with "VA Capture: codec dai not found".

Add the SM8750 compatible entry pointing to sm8550_va_data so modalias
autoloading binds the driver automatically on SM8750 platforms.

Tested on Xiaomi Pad 8 Pro (SM8750 / piano) with Linux 7.3.11 and
PipeWire/WirePlumber.

Signed-off-by: slwyts <mengslwyts@gmail.com>
---
Changes in v2:
- Resend without the >78-char "diff --git" header line so Gmail's
  automatic text wrapper does not break the diff header. No code change.
- Link to v1: https://lore.kernel.org/all/
  CAGutVTOu+eLrzYbnUBkqb05-C5YL-QV75OOy27p42k91YrKSPg@mail.gmail.com/

 sound/soc/codecs/lpass-va-macro.c | 1 +
 1 file changed, 1 insertion(+)

--- a/sound/soc/codecs/lpass-va-macro.c
+++ b/sound/soc/codecs/lpass-va-macro.c
@@ -2247,6 +2247,7 @@ static const struct of_device_id va_macro_dt_match[]
 	{ .compatible = "qcom,sm8250-lpass-va-macro", .data = &sm8250_va_data },
 	{ .compatible = "qcom,sm8450-lpass-va-macro", .data = &sm8450_va_data },
 	{ .compatible = "qcom,sm8550-lpass-va-macro", .data = &sm8550_va_data },
+	{ .compatible = "qcom,sm8750-lpass-va-macro", .data = &sm8550_va_data },
 	{ .compatible = "qcom,hawi-lpass-va-macro", .data = &sm8550_va_data },
 	{ .compatible = "qcom,sc8280xp-lpass-va-macro", .data = &sm8450_va_data },
 	{ .compatible = "qcom,shikra-lpass-va-macro", .data = &shikra_va_data },
-- 
2.53.0
