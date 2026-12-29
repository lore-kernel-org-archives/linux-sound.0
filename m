Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798558061;
	b=dm8EzcrvwDtyHjK0xBlZDUYbF6oYUo5IkB1dnHwwLq61gYHo8SiUQNBz/O2rb7R3mZYa
	 LkSkO8Z0+eGXi+hmc4uXkmd/qsNpS+JX7nIBBZiIeUmDovvy+JYb02Ryx+ZvtIcjPt/RU
	 oKnx9edkGpT6Ta9y7yEpyt09Vo77eJjUZXhsaFJSD7NXgycVAvMepgXsn2TmBoivEycTp
	 B8oGvhvh/0E+z1cjjqaV7gHbaggQqa3BL0C5Mj+etmLxCjGgG14Dwl/h7LZiRJliMMLEk
	 P0vlRxxsGASUepqwW2q6oc+960Py1i09vQaaFolqgxykpYN2N2Vgi5zcn7/rjFSXaSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798558061;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=uPx550F2dhaRlFqOrjtU5knvzEB9Kqx9Yg4EAfjgj94=;
	b=qaTzUAj0296jZLcUIJR+FQYiTCgb4trD0/UCwuX7VTdrKr/iYOmJWvzmGF9jxh4RRv3t
	 cKixR9VPYu+Z/NUxEv2i2GBLCPstBTClDa5+H/Ikp4KXhn0NH00sRfK13Id7iDwdpt1rz
	 fJqdeLFalsfArQu2PaXGtQNofmGnvjOXABrA9omd6dcmAQX1elF1B5XuXqq/H3ASebtYH
	 nceCe+w42rzG7iTGMK5DglJrxXoeQf7/yAjrsu8FHU8/wJ5RbtWnuqJ1HpM2heUkC9sB4
	 59YQnaXKsrSKjryvAcCUqJC6HXSWWvOiUoxv/xKp36MWjF3q0kpGFXwnUsLgorQqioQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hVDxCmdW;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E70A2606A687
	for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 15:27:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E70A2606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hVDxCmdW
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bf3a271d7aso14188065e9.3
        for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 07:27:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798558059; x=1799162859; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uPx550F2dhaRlFqOrjtU5knvzEB9Kqx9Yg4EAfjgj94=;
        b=hVDxCmdWhLN8c1ig9XRNoI+JHhHMzy5Jrxz3u5TkuNXJWzBCGJmx8LgjFzc4ngge7Q
         RHzo80SxKF2l4w56P6YY93q6fdOIFubsG1LUKJk9sCVoEmK4ZDiKmafTKbVMM3GRMol0
         DpToEDIDHv1W+xYby5mcSesydWr3wAw50f0SxrZxmgs/EM9YGu9mhW/SLpyFEzTVpmq2
         cg0jw8f3K0o/P90jjfX09mvTR1L6bqrQTk8mLipwkMkqiOWksniWxrflHB0BQ9/Zu/L4
         dNOQMZKT2vomFSTLvcuxAAq5uPPZAsn9ijOLtuHfaPKIbhOWIAV4dyW845BtTqnpznco
         2/zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798558059; x=1799162859;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uPx550F2dhaRlFqOrjtU5knvzEB9Kqx9Yg4EAfjgj94=;
        b=a41bij8Jg2OZfw961I85EGxw4fK1Me/VrVUKa9t88p+CxmwvE/RE0ZIjKGVZPFeM/t
         i2+ogm3FJcFuaFmUrj+99FDMKtQ2MWdUHIi1JyNaxG2sTi4VOuTR4xIOLEvwPNBa1iF7
         LUFiu1nZbXDXR3cv8hY8eWQE9XY09cpYmKqviaSUkc+b4lfOtDJ04Q/LfkyqbRTCrue9
         NCp8ac9wFi7tUuz6eWPLFLJmial9Oi8swEwG88EeIwj3AenxKCTLnHKldpO+vnB4MaoV
         BXE2WCBDaFLV+M50a6Drn+vMoF6ab7w+iWAAlXEQeomu2NcHqgZX4eX9ud1en4Z5eyWA
         1Yzg==
X-Gm-Message-State: AB4q+uHPs77GuSvf2TNC0nBf4SyW1BAfvpf0WzVlHAD6ngsarv5hVsWn
	5LQNUPMiFqeTe8s8pvbSAsFx2cplJYCa3DlfMh7TaD9bUEQw0P2h7OrP
X-Gm-Gg: AZFdTZeXRigHDhbXsIR0/hMOtCUthQkCjhgCW1SDWHCp/bROghNUuWOdfzPa+idbSQY
	lOvITfiSLjmCdTm8sN+Gn3DVyktOAhUHh/jBjAvAQfNBqX4FBJkbYYB3hKisD8GeygnsL01YN3X
	mhlFOznmzIJ5+1JtrN8jztd7YyiOmQRfiT7Xh6qI4rVN+s7JtGkxQFoPK0IOVu9FIZxTr2Zllao
	Is9HtZ5ODqyfi0R+741olAXhD16PBS2iWWPo0PaddxfTvoZzR3JE14vc9pbXBHjvR1uWtK0rnCu
	IiAY1d+zEtMlJ7aLyrhoVRt5OMDBlmbfltklDTp/wDs+pD7x2Ttj7ws8OxwmdLZTC7p2BOpU2SM
	/+eoVxIxSS1Ql/FM4amcOjQkeW66f6PnQoEFsZVcV0mitVG2P+VAuGUdrijuScvkhicO83MnoRm
	yyPDefZDKUs+NcG4K5WaaqmdXls/YrzRunMNJECVMd3ONXOHY/04/NVEpL4/LAme6Ewm/IOiUHQ
	46IC82jJGNIzTJIrZ3FPEFptqY3IavTpeEFPht4Phf6bRM9hqlnZRW4phJzXN0J7zWn6idzamSC
	zw5pemiVp13i6DDkR0qYIm+HASUav4a7sbkpgjdBF/npjAG7gWE+yEE=
X-Received: by 2002:a05:600c:3507:b0:4bd:93a4:5101 with SMTP id 5b1f17b1804b1-4bdcf8b9125mr378026305e9.28.1798558059381;
        Tue, 29 Dec 2026 07:27:39 -0800 (PST)
Received: from [127.0.1.1] ([2001:861:3201:3d10:21d4:3664:9500:2a70])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46d19f1sm351781875e9.2.2026.12.29.07.27.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:27:38 -0800 (PST)
From: Gary Bisson <bisson.gary@gmail.com>
Date: Tue, 29 Dec 2026 16:27:21 +0100
Subject: [PATCH 1/4] ASoC: mediatek: mt8188-mt6359: drop SOF links when
 there is no ADSP
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-mtkaudio-v1-1-07b0e52667f0@gmail.com>
References: <20261229-mtkaudio-v1-0-07b0e52667f0@gmail.com>
In-Reply-To: <20261229-mtkaudio-v1-0-07b0e52667f0@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Alexandre Mergnat <amergnat@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Trevor Wu <trevor.wu@mediatek.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 devicetree@vger.kernel.org, Gary Bisson <bisson.gary@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798558057; l=1381;
 i=bisson.gary@gmail.com; s=20251201; h=from:subject:message-id;
 bh=FGM291YKTUC4/p6ala86yCQ74yKRS0UypsUqZpKPHAk=;
 b=8vpE0oayZfK2pFOZ4tFLOw/e5bzcdrAjBuuhNYZtESVUSj7taxZCQ4F7p87W6KAiJGdvwJswk
 3vhxR7XiataAfkJzGXFitOmVjqoQucjyq4nXXyMBLHeUERKgJsUqVuR
X-Developer-Key: i=bisson.gary@gmail.com; a=ed25519;
 pk=eaOrLwovHUZBMoLbrx+L1ppj+AH+TfgxkVhIEyrhkeE=

The "mediatek,adsp" property is optional. Before the driver moved to
mtk_soundcard_common_probe(), the card was limited to the regular DAI
links when that property was absent. The conversion lost this, so the
AFE_SOF_* back ends are now always registered.

Their CPU DAIs (SOF_DL2, SOF_DL3, ...) only exist once the SOF driver
has booted the DSP. A board which does not use the DSP therefore depends
on SOF anyway, and its sound card never shows up if SOF is not built or
its firmware is missing.

Restore the previous behaviour.

Fixes: aad45b8aa973 ("ASoC: mediatek: mt8188: Migrate to mtk_soundcard_common_probe")
Signed-off-by: Gary Bisson <bisson.gary@gmail.com>
---
 sound/soc/mediatek/mt8188/mt8188-mt6359.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/sound/soc/mediatek/mt8188/mt8188-mt6359.c b/sound/soc/mediatek/mt8188/mt8188-mt6359.c
index f07aeb637108..0406e3bcaa40 100644
--- a/sound/soc/mediatek/mt8188/mt8188-mt6359.c
+++ b/sound/soc/mediatek/mt8188/mt8188-mt6359.c
@@ -1336,6 +1336,9 @@ static int mt8188_mt6359_soc_card_probe(struct mtk_soc_card_data *soc_card_data,
 	if (legacy)
 		return -EINVAL;
 
+	if (!soc_card_data->sof_priv)
+		card->num_links = DAI_LINK_REGULAR_NUM;
+
 	for_each_card_prelinks(card, i, dai_link) {
 		if (strcmp(dai_link->name, "DPTX_BE") == 0) {
 			if (dai_link->num_codecs &&

-- 
2.43.0

