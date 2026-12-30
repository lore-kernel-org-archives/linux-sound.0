Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624431;
	b=qWahYHjctaTMGCkYxh1vJaZ0A21FKJ+WHrzUzb2gi3OIdhf8M6OqSIwA9dMJFiK7niSm
	 D4IMM3+ZxpjA8SbJl0v6z6s0tWLsUifha19DNBrMvnsjWU5Zm8HZnqhqK/wZD1azQExjd
	 Xt33GE3K1ytbTJbozVtxOKcN78InvmDN7L5r/qDVjO9dZXPVKZOkn5uQL4ebW+I7Cr2+0
	 z5vKskSDylmrR/C4yGC9+4VOKnP2RT7NM7pVKktMaZOhyLkXfxpOKLhQMI4Ep0OnpbjdJ
	 VOxtOO/kCCVmgUftNSRCa8IVETUwMiLUPxZcVvzOnrFCMjk8x5hhFnFRcnjblv0YEuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bkk8W1rfct6+vdIMJXs7zziFwwvrnd6MgzkuDbHxq+0=;
	b=CZj0cdGSSMAduprt5iyj8UEM+MSaa5/UZwOHHf3F4D7ugupVNHfIQkRv1rr08/KGu9Q/
	 bI2+kBtPISuR6mH0PZLdLN2iEtDO/8Eo0gYOS7mpd1Je+LNmGEKZNoSUszw1bmWdoA1QR
	 9Cklb4mi2+2qjqNBwYR67QNG1wDxggRZtP5XpnFWrtrLz2ICX+0Jv22kBZeT6VPWEf3bD
	 Mf76cB2hXbzEiPy4Vr22tJv/7PBArO9MwufB3gegnHq0NMA7OJD/K0u20pbNjait20jsp
	 pvi+jxjCL+YVKZerXHhDqST79Wxj7pFHXItFHLKpf8qB2PVgY6eM6MPRMhCBu57A6iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ufc2hKt9;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77300606A684
	for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 09:53:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77300606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ufc2hKt9
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f712c0186cso41154005ad.3
        for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 01:53:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798624431; x=1799229231; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bkk8W1rfct6+vdIMJXs7zziFwwvrnd6MgzkuDbHxq+0=;
        b=Ufc2hKt903jgvw0QOL9/opF4l2PGY+cubRK0EfRXk7Lz6Q0DwavO+oLOOPPpRtQxv5
         P01x9bdmXwXhAYuPslyVIAt7Kq9e3wfJFteMkiTfRN7kO6weShu2CFBcG0MAnkAlGM72
         oKftR3tyEqNy9tOV+Z1CtaFtUyGUFsUGjnvp9ye1o9vGDV1wK8d93wV2dvwez57o2aM9
         tm/kgxQ6evUGGb3o6Vw2L27lSpi4Y/4qKL8VzNek7UsFJZMevZCUuXhQBir9+R3BG5Y2
         rTaaWqZ8HKOcBrycKLc2x/PwJMm+yKxci1+Q/k3xD6PtPE3fjKEUZL89luksll0g89C/
         2kwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624431; x=1799229231;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bkk8W1rfct6+vdIMJXs7zziFwwvrnd6MgzkuDbHxq+0=;
        b=BaVzf1wcuo9XLnj6f57JkqrzKTUnMrNMUjQRgSPB4tjF5bi2LaSJ2KE+t7Zk3sw+Tn
         mgsbXpl6Dyz0YY2gXD3O86Iacz6wJjae57QtsevcieNDhOIW8MjPqDVjpWROZKJbupVK
         K6jl4yLGS4EKDBWxnRsXikRu8mrd7k3i6xTeSfZU98br+kc2XnlDj+MkSj5ohsAD2KKv
         Q678BA7RJGEThi2F/ib/I8gpC8YpMShb9VjR5ABs+aGXOQl0d4vmsOEuaIK13Ixfhm7R
         GSZY88cNhPrICsS4F3vcyfgBr0aiukDMYf8RcgEEUsxbnHLyOKJNxVn0H740AEedNMck
         uIZg==
X-Forwarded-Encrypted: i=1; AL+hErGOqMltUJmgt32pQ1ma6O02VVRRO+qxEYtt4FfLKYj3JOcsK8V1fSoQv6+NWX2bDjgEvFxquLLjVrLdwg==@vger.kernel.org
X-Gm-Message-State: AB4q+uF4jvx7wcq4bYeKQnCPoFSoD+4URQ37TxFeJwifpw3FPNVSyPXv
	XGQ0m8zZ/afW07LrLuKVviJucic7q/o2TL+Atx8091i8tqUFl818aExg
X-Gm-Gg: AZFdTZe6k7K6XCV88tlfyDKbi/H3vb77YpEFJeC7nOjzz246EZp8vF5+73gyXeQ7pFN
	/EQIE3805k80huapkgiVctdDOZgIPX6k/E+9Bn5kJR4RWd0Jam8bVDhZSin6kLJxRWQ0RzCFN3r
	ZKkS1RF/dEZbgkt/LT0qnA4/61hbRGC10PcbI37Rq7IIAFaSbsem6yaz2Bjjriuk9twmr4Ws1Dz
	uk3aqV8hKpV+U0dSh6A2aVASKJCHWDq7vsbmHkJQIe31O56bsCLqNFIJ3/xRG7FL06JEkvDf/7W
	sjYhHShDfUcByDb7byVzDeXysm+1eIzWHotowQlXEvdxPr0e/FO2EXZStnFk7sxJy5JsyqzY7Az
	F7SzKYKkj/QCGi0PEnytrbWQzcvvqZIYoEKBVFGyXlMmM1vRnC5FjYHRPiaFxJlMn/WfMN/1mko
	l/ipsIyDFeCyx9N7GbHUtFTB65ndpYhkduqw8Yj4LgyjHuk/w6NeobkSGSSCnScWst0jiO0dZe3
	N7fajPrm9wLFM+H5w+qyrSPYeUWdVv7h9sb6zb6SH9nCrlQgoq4fPsm0njGS1GiCrk+8NI3C7BG
	D09iKA6RWUxIFZKBMe2lDU9hs8MEtbc250S9vxylw1x0s/qTQQb0ukH0jtclMHvlmF2IE6TUg8K
	c0PsS5zgGyxBfBPfUegMFFIwxX1pVuYOyikzO/o9/Jv5CbU6/ZxUjzMAdA4mE95ezNA==
X-Received: by 2002:a17:903:98f:b0:2f7:20ac:dc77 with SMTP id d9443c01a7336-2f7722fee26mr222961465ad.50.1798624430702;
        Wed, 30 Dec 2026 01:53:50 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b276sm24167047b3a.20.2026.12.30.01.53.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:53:50 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Hsieh Hung-En <hungen3108@gmail.com>,
	Bob Hui <bg9oxa@163.com>,
	Binbin Zhou <zhoubinbin@loongson.cn>,
	Chancel Liu <chancel.liu@nxp.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Romain Perier <romain.perier@collabora.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	John Keeping <john@keeping.me.uk>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-sound@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 1/2] arm64: dts: rockchip: Remove fixed MCLK frequency from Sige5
Date: Wed, 30 Dec 2026 16:53:11 +0700
Message-ID: <20261230095312.164558-2-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230095312.164558-1-phucduc.bui@gmail.com>
References: <20261230095312.164558-1-phucduc.bui@gmail.com>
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

From: bui duc phuc <phucduc.bui@gmail.com>

The ES8388 MCLK on the Sige5 board is connected directly to the
SAI1_MCLK_M0 output, rather than to an external crystal or oscillator.
Its frequency can therefore be adjusted by the SAI1 controller
depending on the audio sample rate.

Currently, the device tree specifies system-clock-frequency as
12.288 MHz, which causes simple-card-utils to treat the clock as
fixed. Combined with mclk-fs = <256>, this adds a PCM constraint
that only allows a sample rate of 48 kHz.

Remove the system-clock-frequency property to avoid treating MCLK
as fixed and allow the clock frequency to be configured according
to the requested sample rate.

Fixes: f4a9c9fbf02c ("arm64: dts: rockchip: Add analog audio on RK3576 Sige5")
Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dts | 1 -
 1 file changed, 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dts b/arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dts
index c5b2f22402f5..4308e6e712b6 100644
--- a/arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3576-armsom-sige5.dts
@@ -82,7 +82,6 @@ simple-audio-card,cpu {
 
 		simple-audio-card,codec {
 			sound-dai = <&es8388>;
-			system-clock-frequency = <12288000>;
 		};
 	};
 
-- 
2.43.0

