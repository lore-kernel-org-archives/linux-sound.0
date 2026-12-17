Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499308;
	b=qbiU4PB57tf1xZFfnfIQGWdLyGdi7k2K2tWOcc6LXYKKOP6zDzwmUQtj8v0PBuM2vxa8
	 ZcUvH170R9prPBRrzaBC0BsLNqj+Kv4IXoPNUvB4lB7c6oYWKItKFQZY/pVsO2DGVQ7Sb
	 ulUdJo2D2wGCWhkuxJOhXGNYScUFDtAw/305Z9GSppc1qBTxAaEPjxgBg30hYZJn9wG+d
	 pGO/76sSxYyXhcXNLarIkIPIp48iw8N17lNjRhSM2h2BGeUMhPQbt8v29z/r2bQsNvn8j
	 D0Oc4Xn2zEBMdqDhb8WguE8leetNBIe1mc9U1yGGeo5h/YAr/38sgmSD40IWGZhczAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=NYWAid1d5FD4vb+gz5wdWjI2D9Leeb82UP3Jk9kqmsA=;
	b=NIXuIOJk5WGPCj6oJG6ITUgMqvIyTeUKHHUfuBbecmvdEpRLpOc0welLN6oOX+0iPafn
	 WpXuP5aXtgJX8LUnqb3D33GV19puFhkIv6jNR7iVXEmE9tO9PomihzR+TM++iVi3cEVDp
	 xwZEY8HVBzzTpYRaB0tOZ0JEewnPHY4kvzCyT9OCR92O/zydRY96SmjLtGd56Y4ZdKpw3
	 eloeZo4NDp6Hx8OocDjfU+yxuugaTSePYTSrQRx2iMNSy390NR+fXUgTtqi1tBEoNM8Pg
	 RWRT3bZ7ZFFOfZynhn4raCS98FXlPuRfbxc0KDV7sTEW8nCybu5LkXJWOm1Uamnw94g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=EzKXyDMw;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23E6A606A329
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 09:21:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23E6A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=EzKXyDMw
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-492f0a1b685so415428f8f.0
        for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 01:21:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797499306; x=1798104106; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NYWAid1d5FD4vb+gz5wdWjI2D9Leeb82UP3Jk9kqmsA=;
        b=EzKXyDMwA6RT5NjXAhYpKOntTYNe1pzQ0cVRuDKwgQRKRPBliv44eueRGgE4aiSLih
         +t2J4/ksiBY8icd1puXnx8sZpJYDnMJjHA83QoEidFzzJMuEqCZGXT7h88+H7iXT5UEv
         3NrFVtDRzVpTvXVnWvSIiB+HrW5JR7hO5i2J7CE1QGknJvET/EZcLsxHfwJk7pOcSME6
         LAVm/IS4JnbBtmYGW9491Lt5QXRbD8G7CtokPje9svCeLeDz0Clg2S9BPuzMFe49FIXJ
         M2P/TcEUdXOrjqKZKmVdmbyg2hm/SB9CQvK8ElUh9yidgfGTz4A/hGHr5+YXAa1EFdzp
         e3Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499306; x=1798104106;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NYWAid1d5FD4vb+gz5wdWjI2D9Leeb82UP3Jk9kqmsA=;
        b=QucxvRL4udYH41/yEWO3lpaSiSafq+514iKO/1FOsy66LvRm8vgF2o9pmFGPkHzU55
         vO/0HiT4+3OntrFcfT71ZIWn7zt7HgQBJoVjodLByH11QXVCyCH+M81+gYI8OUsdIPVR
         oO9GQqo4o9td9a3qloa+aNjWCIaGqQ5AHH2NzjrMpo48BpAxtdus5tYeRdXvt5MolvsN
         520Tg9wixN5/V9Y7MqOrtRY/azSpSogSycZpkV5xARs9lCngFss9YQ1MGNo6Qn6hAQ9G
         iSERhQt7/WZURSYTaqH7vKY0HC80wAxymPBgOhEBGkyscCFb2qmzAdwkWzhPLUDbS3j0
         fXKA==
X-Gm-Message-State: AB4q+uHcwbGt8RHwNVSawrxN8CAhnHrd6l+8AYf+dhI9h+Dc0lhfoMUF
	i9XpQVaq4qdbkuonH3/MbxXvpAzvYfOWltVh3oBlOL40zmEKMJS2Z/scT/9KY6F3UOw=
X-Gm-Gg: AZFdTZchyUvrhm4Gz+eRMwdeeXcIZWKolPA4klr/+jSMStZmVA3unVzroGPEYo0dao8
	HwPWdWkJ+cWESm7a6pFHFQnn2fgMH4qzN1zlPX2Dlc3zVacg2xnNTj+6qUcV0ysmxeTIQgU06o+
	YSUW3xm+1oQ4nRCSaOzWdX48sF3/sEVrMPH9ERATyRKm73ajPubxAUZBQzXbA+JuoIjzzsoqFXw
	SFbsZ+bn91CKoHNNYsA4nkPpgAmzwVF/KjuuSJBJGJe5dz1E+6S1X9GpsECL+sUVuVMI9ox4Jm2
	HFIgxVEvsSzMGKmDgDJK6ZLhJdxio2K3hJLIRfIujRrdtcWgdaiqTPVjVjkK7OR2Yp5wSwfDKLj
	BRHTcjjvU59eA48x95/UAsuTtWQaEbk5TLerUWs8I2zmfa5SoZ+3D8YWB4sQ9A4m1hFcX0nWhhr
	eBIsfEJlyktxHZhBBJhmuXioVkv1DfKFTKjatyZ/CBEi8Lh/iuqZ6GVGUGQomWmjWR9ZZVs/X3+
	ri1RnSgtNuhQRMNGToks3R2hbiYdZuDLuHNifO2tpjzEV04Q5YwiTDhVPXdSt2xkFrP7YBeJo38
	IESgNwsiKEuR/y3o4a5b653bgpt9TU3+ZrYZyk9C331GEBxojJy4fp4A
X-Received: by 2002:a05:6000:2c0a:b0:4a6:4ac6:d952 with SMTP id ffacd0b85a97d-4ec1e238423mr1969717f8f.31.1797499305883;
        Thu, 17 Dec 2026 01:21:45 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c573sm11576152f8f.22.2026.12.17.01.21.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:21:45 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 17 Dec 2026 10:21:35 +0100
Subject: [PATCH v2 11/15] ASoC: qcom: lpass-cpu: name the codec DMA regmaps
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
Message-Id: <20261217-topic-sm8650-lpass-cpu-fixes-v2-11-e7923adc2ccc@linaro.org>
References: <20261217-topic-sm8650-lpass-cpu-fixes-v2-0-e7923adc2ccc@linaro.org>
In-Reply-To: <20261217-topic-sm8650-lpass-cpu-fixes-v2-0-e7923adc2ccc@linaro.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Venkata Prasad Potturu <quic_potturu@quicinc.com>, 
 Srinivasa Rao Mandadapu <quic_srivasam@quicinc.com>, 
 Kenneth Westfield <quic_kwestfie@quicinc.com>, 
 Banajit Goswami <quic_bgoswami@quicinc.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Srinivasa Rao <srivasam@codeaurora.org>, 
 V Sujith Kumar Reddy <vsujithk@codeaurora.org>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1526;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=OTdvqvefyxqRGi/psIKd23sFtNT++aqCnz+We4htVrU=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrI6mc0iwqcW4zw2oILvIrXBom7gqAgHpyQ3O1/3Wa
 bR3HFvaJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayOpnAAKCRB33NvayMhJ0ablD/
 0amhKSjvev4Pke1YxqKI7f/RkYiMutji4d/M2UHpIy5cd1L40dxngDvuCAAVYJNu/b7z1/vXb2quzB
 t6OLJWmZ46M68Uy0dDND0csYw7ZxX4Pi98SLZcWm2T9jPtESr7LFTL8WOSBEjjzUydgN2g5fbiqPfv
 CtqGm4l7GT+2VsVu9htKqz4OxaZOLgyyuENakcLY3Jav7lp9qVR7XcGGDD+gDbDRxxifOLc8tq1UmB
 3q/S9Libbb1QQFJNFkKu57n87i+a9HGSBnx2gf02OuCGe0dv78zXrR9vcOYwEowL99ks+eY6J1ursn
 4BvXKqWa2RzQ53Mu4UMQLntQJNPIfsP4lwuYc+5oFfyliBCqR53mS5Nk6uITxACTC0UxuARUsv65TG
 Vm9SmS7CqdB4m7j3DAjXl+OEJA45h72jLefRLj3RgWpHFVIKkNeZ0qucFJ+7hQEduX1fw99yHXymuQ
 oSHUo2dWbs3lyUfAd8SVarcCwhq1bu3o28UmqDuwJBCTDcz2+LKxLnNeJndNgRzoDKq8efVUCw3cvc
 oFRKdlWgTKgJ4cvxpWv9nyp1l/xoS7vrBSwq+WtHsByBEdNzcuSkyShkf7SUL+2scmjJAoN2Zj3stF
 YKrCJ0nei+e3ZVu1JnBnWBDiV6EoboKx235CPSoIZLnjyajpjmDu75tacV8w==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

The RXTX, VA and WSA codec DMA regmaps are registered on the same
device without a name, so their debugfs directories collide and only
the first one is exposed.

Name them like the other lpass-cpu regmaps.

Fixes: b138706225c9 ("ASoC: qcom: Add regmap config support for codec dma driver")
Fixes: e3d64d34720b ("ASoC: qcom: lpass: add support for optional WSA interface")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-250234@kernel.org
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/lpass-cpu.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/sound/soc/qcom/lpass-cpu.c b/sound/soc/qcom/lpass-cpu.c
index a49ffdbca0b9..357756282dc8 100644
--- a/sound/soc/qcom/lpass-cpu.c
+++ b/sound/soc/qcom/lpass-cpu.c
@@ -1107,6 +1107,7 @@ static bool lpass_wsa_regmap_volatile(struct device *dev, unsigned int reg)
 }
 
 static struct regmap_config lpass_rxtx_regmap_config = {
+	.name = "lpass_rxtx",
 	.reg_bits = 32,
 	.reg_stride = 4,
 	.val_bits = 32,
@@ -1117,6 +1118,7 @@ static struct regmap_config lpass_rxtx_regmap_config = {
 };
 
 static struct regmap_config lpass_va_regmap_config = {
+	.name = "lpass_va",
 	.reg_bits = 32,
 	.reg_stride = 4,
 	.val_bits = 32,
@@ -1127,6 +1129,7 @@ static struct regmap_config lpass_va_regmap_config = {
 };
 
 static struct regmap_config lpass_wsa_regmap_config = {
+	.name = "lpass_wsa",
 	.reg_bits = 32,
 	.reg_stride = 4,
 	.val_bits = 32,

-- 
2.34.1

