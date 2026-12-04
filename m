Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383059;
	b=z6C1mu+Hbp/PLrDpVwolRz259XC05RYLPTYWT4bmqe+X/D5VdJbBSGNuuKhO/2Grysrj
	 Isnyx93mm8LROkQ/LbSl0iF1jeuDJI3Wf4GnBAMlFhgcaQe1RFjiNyJ0Q/kobZ5mPwDhH
	 S8RrSQI0xaOEP5IOBtX7AMCnWuTr3dUnU8ORAaRk1lmldRa23sc5fJYCKWA+53EOGp+VT
	 eYJe5pjZnbOt0MCdPVr8WqfZ0I2NR15BtwCNjc/VY8PGx0FOzxsHr5banqwLGHlDTK5sC
	 Oswc3q5vwCmfjZWW1mui68UTbiYLfRhTqAvsJNS6wUF8KCWQ9FFkdNUJcQ0PVAAqkAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5PglYMJvkpyELJAGZL4//DcE4wBmsJ4W6fBbijXGiFM=;
	b=INcj18K3M7634+FFnZj/lVkoGiomlQXSd2JGx9chPD7eb1LvKyzGV2+PAeN0uRorgdYK
	 Q4kxw42Nnkg/GKMyZg61ANXIBwMBtS0+tADRkO32iIJyr8vxBSc0pn/dupzklne40EPtA
	 myaP18zONcz4dJycWexh4tEtpkXSoPD5+sDN1ZDIdCv/lkxPOA1MHiHcr2XPP765pp0vk
	 qt1cImkU1JvfM01DtETwOCGNON1pm2gs2PaxsubxY4bSvF9BQqlrrl8E/kAwcHBvSektg
	 1VRKCACmyWhMkOfC3UYm40IWLmT8diY5i8VVHDoY3sN4/nfFGYpgjkB3dwuwJaBK59w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IrePe94I;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 804D2606A680
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 11:17:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 804D2606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IrePe94I
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-89d6bd67045so468116b3a.0
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 03:17:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383059; x=1796987859; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5PglYMJvkpyELJAGZL4//DcE4wBmsJ4W6fBbijXGiFM=;
        b=IrePe94ICZgS09GuQENnriDfGxLaTkD0dJN7D/ZTH1OCYLSianO1Lbha3MZOPhgZbi
         kG3KOYZuTgAf6ZDohI8btv6DD2evbvPvXoxtSMA3s+oYUGQQGRGenqRPaLeJQ7LRtNG0
         LxTC7iynOvIxkYWVplCC3fRJrU66LUaN5P/aTfehgFeXjlBzgu5qiQ08uQnNGpMWOjYE
         wif2AQvgCR1J2VjdinQuhmyFVuWfBz6Idike8XvOOBEBxtgOAowmg4sQyB/VOcc0HISY
         5UlRWfCn94jCiAraD2YIl4jZEK69RKKQw3oTFjnuQvOz7tiZ4odVTrG2M9kqYnSz+NAN
         GDaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383059; x=1796987859;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5PglYMJvkpyELJAGZL4//DcE4wBmsJ4W6fBbijXGiFM=;
        b=1SFBDgxtIZAHgn2rSrHVawD3kHoNrPwjiFlpN+18NC57XPWES8uz1J8KvWfW2r3s+I
         sgDupcAtzyG0ZhPJQuYRvsUZG5ZEVdLFvMBU9DN+2j/QYYgwJftkCDSTuh3tMZhgKKuK
         PrGYhTsTTqWfk6o++VREJbIwTvL+uoxt1cxeB65WDd0HOLJlfO39ivZwtks3jzDLZpn8
         4l7SCCjMjB+qkC3tJjrvfT9yjlirQQlD5QJc5QtCltfh6B4S/0wx9IP3esIOLr2XITqp
         Ch6mdW6NcxMpoERtvOvOq9IjrZXhECTvPKJ+UfT676bHtfDvY/MSawf2RnM/o6KH1wzH
         TA+A==
X-Forwarded-Encrypted: i=1; AL+hErFeUKgm3KyiD1ghzN5bbE74kmK2WVxsJCbvp/kMwjM+30vi0mdhSuIGMLVGZPG5iFP0WJTJsXdUZrwc9w==@vger.kernel.org
X-Gm-Message-State: APuU4Z+g/i6P2WWxv/VQfz/FTy1ze7JfKhLaU5WKyX72WmOCdHWTfnCk
	O2NMul3bsnylQdmsXJPDUITbGte0vXixNl3BqOrJVF0YBTijooSz77Fh
X-Gm-Gg: AZFdTZdiygHqeDMXadMJx5ZeJAYHkeV2DozUMnLlFwS04TXl6VIelQLBdv3S5Ty+E3X
	rfaPUqZhY8Owfv5nQbDGWvPbXBkYzkyrNkOrUiCa1sAmx5lgLnPqkNEngT9aY1F9mGGqCSlUQzT
	993Yxb6N1rlakOdOc39EXiYeyDPhKZC5Ya/ah039SYNXh688USjzom9A0ArmH8Xkm2EDFV3aTon
	XOp4gfYoglZkUWapGOO9UpB2JGM7t916u+r8l3w/TfiuHlTWmdbgUZiLpLCajVqGSOMXX1veQpc
	YVW8au9liXr7ZVn5Ex/bCW1hLQBkxozbQZOZaRgI954fDCrInTkyAlE4qzaMjRUb3F7YXEFvDgd
	uEyZfXcgHP/uvPBHZlpplJl6amMX7a0RXkmXuohM5Yy5XOqlJbGmEz+NbLF8KP36kGQE8o8BsQL
	8KPuI2FnXpwnq+gHZJL3iqSFKCRbMOco9eqmfWgWl++FtATvYBPlPa3Fw89Q1RzaSWZ85FDg9gP
	3/ACa8wAcgqn3vYfQ0JTtVZHMiubdsYlHhWk7pdFqal1nENucq/LUkfwhY3yOkxYeS83e0Wxs5l
	dEVCumH7IzAZAfWjbJQf7pZrg5d5YmPlh2277cN+HIYrH9mdPR0rE+O4EQxCaIB3sQLgslvDXer
	+0bPGnB8h4fhY1m0BMZjcCghW3Mu/z5WnNDxetS9CBH0J
X-Received: by 2002:a05:6a00:1305:b0:884:831e:d0e3 with SMTP id d2e1a72fcca58-8de2d71bd98mr1182594b3a.17.1796383058888;
        Fri, 04 Dec 2026 03:17:38 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de127ca8e6sm1317298b3a.21.2026.12.04.03.17.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:17:38 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
	Syed Saba Kareem <syed.sabakareem@amd.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	wangdicheng <wangdicheng@kylinos.cn>,
	Chris Bainbridge <chris.bainbridge@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v2 9/9] ASoC: amd: yc: Simplify component registration
Date: Fri,  4 Dec 2026 18:16:44 +0700
Message-ID: <20261204111644.63432-10-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204111644.63432-1-phucduc.bui@gmail.com>
References: <20261204111644.63432-1-phucduc.bui@gmail.com>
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

Return the result of devm_snd_soc_register_component() directly
instead of checking and converting the error to -ENODEV.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/amd/yc/acp6x-pdm-dma.c | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/sound/soc/amd/yc/acp6x-pdm-dma.c b/sound/soc/amd/yc/acp6x-pdm-dma.c
index 99977b44bc9e..057ac5b35894 100644
--- a/sound/soc/amd/yc/acp6x-pdm-dma.c
+++ b/sound/soc/amd/yc/acp6x-pdm-dma.c
@@ -390,16 +390,9 @@ static int acp6x_pdm_audio_probe(struct platform_device *pdev)
 	if (status)
 		return status;
 
-	status = devm_snd_soc_register_component(&pdev->dev,
-						 &acp6x_pdm_component,
-						 &acp6x_pdm_dai_driver, 1);
-	if (status) {
-		dev_err(&pdev->dev, "Fail to register acp pdm dai\n");
-
-		return -ENODEV;
-	}
-
-	return 0;
+	return devm_snd_soc_register_component(&pdev->dev,
+					       &acp6x_pdm_component,
+					       &acp6x_pdm_dai_driver, 1);
 }
 
 static int acp6x_pdm_resume(struct device *dev)
-- 
2.43.0

