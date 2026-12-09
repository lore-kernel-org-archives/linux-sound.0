Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835932;
	b=fveAyjVxD9MpHYxbP6j4ILTFuFNYgVQCFyJDX4ZpxRv6/CfkfEtuH/HRefpAutzajdb/
	 BEXjFM+dzOX18OKTOAbrEZ/YwpNOgy9Qf+HwiKKeGbaAPHmqvBUGyII1qRG1P/P90m5ac
	 L5VXcVLrf+bJaMgNxTF6z/+ErcwcODlX23RYjAz20a8aLxKwKDbK39FjrvGfjoYiE0oGj
	 mlkP+LP4mk4GRqJyRQzPOCQJGTFEZwNS6k6CSbMGjxOUFxNGOd0/fIkVPptrpQs14apv9
	 Ht4vRFX+QlrbIWGSo717PRNACK0C6Tl0/BnkGqraI35XwLGwR+8QcusnABHaJG8AkiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835932;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=9k3sJyDIIrd2m44kJNDvGie5ecrQcfxZ9q76utZAs28=;
	b=XbrQzCAJ7jn+X87EEQUs+mQODWQ2/EMxxTXtIxxmlk8Caa78RDcdoVB2RRxEq9yMDcaa
	 b1uyW4GOe+AWJOjPMDHPr9cad5q5uALWRCPrLgpbT2yL9w0qJEIJnKlqxkaGK+KauMmBO
	 0Zx9RZx4M5QlYbFVAAzRtNKEAQrsy7FE5puV1BsGnBuv9F/1dR5ZLX+xSv5ZUNsOCVpMB
	 SxLo/k4I/cXtvnxn6N7p8Gil4o1PWJJaGPXlyfI2PAm0jIohxMDDTPYRPZQdQx5rpjEMs
	 KTkfuleJ9xAS2IO75oD1dDTBbHejjcIrAwC7WI0mAQX3+Fz++SRvKdO+YkM8OPeISMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=akpnvENZ;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FAEF606A682
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 17:05:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FAEF606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=akpnvENZ
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-49412eb1474so841317f8f.3
        for <linux-sound@vger.kernel.org>; Wed, 09 Dec 2026 09:05:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796835930; x=1797440730; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9k3sJyDIIrd2m44kJNDvGie5ecrQcfxZ9q76utZAs28=;
        b=akpnvENZUXDkkuEn2jo4YFwkj16KiKhQF5vnOqyVC0vnLZHQeciBtFRuib7lQUmsjh
         hHlTeu6TCIbecblE18V5qUkpi7xC+Iaid/0BPzptXcBjd9qO0G8B6TSg/ye8VJRkwKT0
         0oSiQ/H3xnGw+aKMWULPmX4UFCRONInB/mD3oDidv9tN/yOGT+862hHWcagxUNBfompU
         vJf9/fgKcXQ4cdJ1LhgN7z7DF/ZZx0fYauowiid7JZI0D7h0QLvNQC5AA8lbttowh2St
         n3IHgYsClTYG6E5OeO79IPHfXtPwYLvwyzZkJ3zz20uoBXNzMWAA0c82mjFNUFp/KTOR
         A6Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796835930; x=1797440730;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9k3sJyDIIrd2m44kJNDvGie5ecrQcfxZ9q76utZAs28=;
        b=CHF/VV0wI7P3Iw1dKUmicF/a2p2k1ikUNBABWBThNn+hSsCuuXA87iFJFEdrRL/PsU
         iDEdhwSmV8dd5LQg8bXWNPPyxHmOV/UYgsfeqZx8cJIAlRBj4GYLfU3H8gZiPkAt14VV
         FouavKaAUz+6Xve9/lu7y80pDyoUqhciIDadq5523Vo/yY8GSmZ4/Ckp5ZYeaGbdERrP
         ZTF+PdKe1zGFN5GF7V1098tgseuZ1uRCJpmkCFJyZfXzBzwq6hc/ya4W2RJ09LiTZQdN
         h48VIXaeHsnqW4vmNq9zgn3akfHjgzcTEhF5wzoqw+TQyFeSQWZA10D9SeRLcCGNb9kN
         KMrw==
X-Gm-Message-State: AB4q+uHliZqI/VnczxtOLxsP26J9dvxlN3Rt2XGanP37BzEAjYuDTFUR
	u2+nIypWqkfyWIiPjCOESFPSWUY+bUZAOatSZdgKL4Wp2Cvten8qA9ke
X-Gm-Gg: AZFdTZciAJzVPiA7aRqnLNYlDjpAvOn+jc3K6HFfiVk2qqdmLZg+P/XEdRAX0epBN81
	dSXkEiM3TmTEh+TYzFekLj77pVmDWy+VUNI0YbBhFgMGh9XQoBwe2S+o9UQ6+HIyXFeT48H4Z3d
	7fB+f2MwNoLOFAGUyZcHuwolNx4JzABsFctmAe1scyF9ypciI68Y5QvC4GVhopRv/bWE6Yd4O8X
	/59mqPHFfYorUAEqHLDaI+CG2uc0b6u+WTJqicNs/zBtzP0zF6kxMNLlFtoOMS8MMbxq5saf3t2
	q7X4wMV93+TyveQ56/1Y9oCsOkEj89x0L7s2gNb7IUKnaV4S00nUOlrLcF+abgtRExnf9rq1QTN
	Iej+0X5wx/WnrAlTIKwmqBcUwwZi0AZC63P/yA7nRI5M9ResmVB24Xp8va/u4jyRo7ElBVdtwA5
	KDCQdF3wqICasORYC74zdoEFQSWoR12nMYAdciZ2sfdE1Ir0Gw1yCSCk5DHJtjMAJMPzbqd7r1O
	0U5adSGbpQU38VMaYxErfZGck4WCH/js7hBL0lh5HEAXiYO2xFVdv5wD7LhUrEWWAMaLXSExA2b
	+FwnI425wUZE1LMNYG5g1Sp4PP61LkOetTAWgYoAMaNDitgafuvn68109S7MT8Fh7nmzWeHVJTc
	ZlxUoikLH5K4tZ+AgU/SciELLiG7jNo1ZJUxqlxvX9nHqfGl0CPURqNWgnCzj
X-Received: by 2002:a05:6000:188c:b0:48d:fd4d:7fbe with SMTP id ffacd0b85a97d-4e18aa3341dmr1149774f8f.2.1796835930173;
        Wed, 09 Dec 2026 09:05:30 -0800 (PST)
Received: from [127.0.1.1] ([2001:4bb8:139:e73d:a170:4d18:e357:1e45])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e19604d2e6sm866513f8f.23.2026.12.09.09.05.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:05:29 -0800 (PST)
From: Javier Carrasco <javier.carrasco.cruz@gmail.com>
Date: Wed, 09 Dec 2026 18:05:25 +0100
Subject: [PATCH 1/2] ASoC: dt-bindings: xmos,xvf3500: update maintainer's
 email address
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
Message-Id: <20261209-update_email-v1-1-129a4db93ee9@gmail.com>
References: <20261209-update_email-v1-0-129a4db93ee9@gmail.com>
In-Reply-To: <20261209-update_email-v1-0-129a4db93ee9@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Javier Carrasco <javier.carrasco.cruz@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=937;
 i=javier.carrasco.cruz@gmail.com; s=default; h=from:subject:message-id;
 bh=oyozhS0ojjkmRvNa8r0dr4sN4b0xZBl7vPWfCOmXkuo=;
 b=owGbwMvMwCVm0N/85L2KVTvjabUkhmzJrrCl6Vv23a9qfHRwF8PptTwXW7KNdqtVfv0ptSNzz
 t6/C/jtO0pZGMS4GGTFFFnq70o9iDx27uk3n6MLYeawMoEMYeDiFICJBD9hZDiZxsY18+g84Wen
 hPouPr+97blqiMSCB1Uzl/Z7rb4UemghI8MDLe3Vy7O+Oezd/XFL1SmLSm22e/K+bXdfXu9SbeH
 9V8UPAA==
X-Developer-Key: i=javier.carrasco.cruz@gmail.com; a=openpgp;
 fpr=7FDD1AE059C6CEE5F64CC5A1308F83E4EF243A87

The original email address does not exist anymore, but I still maintain
this binding.

Signed-off-by: Javier Carrasco <javier.carrasco.cruz@gmail.com>
---
 Documentation/devicetree/bindings/sound/xmos,xvf3500.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/sound/xmos,xvf3500.yaml b/Documentation/devicetree/bindings/sound/xmos,xvf3500.yaml
index fb77a61f1350..58beebe0fb47 100644
--- a/Documentation/devicetree/bindings/sound/xmos,xvf3500.yaml
+++ b/Documentation/devicetree/bindings/sound/xmos,xvf3500.yaml
@@ -7,7 +7,7 @@ $schema: http://devicetree.org/meta-schemas/core.yaml#
 title: XMOS XVF3500 VocalFusion Voice Processor
 
 maintainers:
-  - Javier Carrasco <javier.carrasco@wolfvision.net>
+  - Javier Carrasco <javier.carrasco.cruz@gmail.com>
 
 description:
   The XMOS XVF3500 VocalFusion Voice Processor is a low-latency, 32-bit

-- 
2.53.0

