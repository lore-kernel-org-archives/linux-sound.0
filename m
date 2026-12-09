Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823690;
	b=qW/Ubn+Ql+MMfZ/Vma1A6Yhwu5wQC9vtCeclXRPUYajcF+ESbTDCNrNwC7K1XP0pon9M
	 CVCYx2eNbuBFxQ887jJkNAy5P4bP3iq0WVfnU7JEkJ7kYhXlfHRwhLptXg+ph5q/KyMiM
	 gGRIRY251fVXnPZieRGO+wFV6PTsjzJs7fikey1gCVhlGjFmBzvH8CbQ1BDR53Hm7cgvz
	 2+c+3lpE40Au2Q/14eqsaAqCig1eGPkoeYWWe2Tc//D89CUhkTIm7AafAqjV9uOzG2sN5
	 rrbE3GnxeNTs3di+W632AaKIPN4qtBA1LzspLZLeW+CUjLXj9Nmv2Ui0563/ODM7GyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823690;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TcyuPGxh4m7k9teQ3veRhS8mlDkX5EogxEEy/rspgQg=;
	b=hHwU/tiWy2/jjP83JFj4G76SaHO3WtZrxqOL05K6EPL9UpQJtoCA/su3GniEbMfAvNl2
	 WtW7WW4DFNq7bL0DbwFqQPzJlHJaMhHLU5dfwY+lJa62rftgQr0XVNkJYAyn3gvUTY74m
	 xVXG9RuBBMLlHH8cfg1vxrU7tR4Im7g9YlPYWuqbUgCD8DkUhCunUKn7F/g7iCXMgzRKJ
	 35+547Gtgg22vXwRKrd2BceAZHaBBFTzb54Ou0f9kX01hIScxmG2ahECK66vmwUjykP9p
	 x8NLXo/6/TuU9hDkXtLZ3TBm5/MZX6n7oiNFfAD8FtwAgxL5pr1rKeOFviMJkc20LJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RkZtZdFa;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CD23606F79E
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 13:41:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CD23606F79E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RkZtZdFa
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3874cf36e63so1423758eec.0
        for <linux-sound@vger.kernel.org>; Wed, 09 Dec 2026 05:41:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823689; x=1797428489; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TcyuPGxh4m7k9teQ3veRhS8mlDkX5EogxEEy/rspgQg=;
        b=RkZtZdFaCiuNJdajrAqqRhzEl1CVHYrCK3cTzmasXojsdUKKKOxgRobmSRhwb7FpW5
         1thjcl/BwIzx/trL7v1dMIMtIdi4t0kIrGJrjxzahhY7EpX2PiMJ3w4dZVeMMvElmXKT
         4xKuOm1pQlOCPet+lU6il3Iu2Q6ZlDQTHRgvPeHKST4dJP0chcmasJTDuwsh3FWtbI1P
         LV1OV0eoLY8bIlNtdj6WF2hxlRsej8ahlXux+tXlSeaLPMzA6hUF8Apmt/eat13/uBVB
         Ma2o7y/siOq6t34qSHa3JiEfxtyDjSlgswRk65nY/iH1rqoyMzsF+tc4W4bzbIoR655f
         W/yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823689; x=1797428489;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TcyuPGxh4m7k9teQ3veRhS8mlDkX5EogxEEy/rspgQg=;
        b=Q+ngrkjOiAxl0F6M8Sjpxvxqlk8c2BMVgZSN+/62Pi9RzutdtcuS7z5lkZzEqJoq1b
         jrBXvcBW3hcfSs3rIpGLL2vxqE8+5aNvn9+F1wAH1xWw6/eYk2hbb+qzifydZ+Trbcgz
         Z0bc51R3J+r7gvPdQ5jOx89UEuDT99WOGhRfsj+JHypj+VRVz3wkv4Rp+kAsawRiA2p6
         j6B2alH20sQN8vc23exFM13VUOwWLmX0d9ZPWGatlAUZPAEYZcgdx/MgEFnnEtq1Mrzx
         JYXhsQ78Gd5KNKD079Ii5yZtGDBsyUQLOQByUGVMDoOvJ7MNsVe69STnxrDIjoN/VaIR
         4Cow==
X-Forwarded-Encrypted: i=1; AL+hErHd4s55LVWhy7H8pnrvKo19LZxZ0WtZNaUyyuhUoKxmPOtFzO3aHsbJrT6I3RzrgEQixWxBhPqlMPIYxw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHK4e/fBs0Ggk38ETDZilWXKpP7E78JHyYcDGDx9p7wJyx/ebvG
	4Jn951bvo329jmCY/zm72HbReqpV8u9MJdnUtp4eC5d8vFgD7eZz8b1n
X-Gm-Gg: AZFdTZdPyS9pe0FKe8hRAEY3GskEndo0AFAirsIRB079qigKs2Rf3qU0cSodTNSbj7D
	DuzpVyJskNhJ0iI/jquM49qmiK8B7Za1sdD5ZQ7qPPJB4yNtD4un9eS+lZjXVZjIMZctrYTd/ZX
	20GVuX8VAv+obDYFnQGguFlDgtnU7uYOqwhzfh+R53xZUrNm5piwenwL1GX6ZIQOnn0Xu7wUVPs
	UUcAW4lIIaxLvuIxhzzUeAt51LZsa9WLHS4A0ZdYCzrNe+RkNOh4JbJDmjKhwHpcB+GzyrUgwnP
	ajWj0SdprNp9jUD+LOB0pH+cOMdm5s327ed+i6pBsgesHIkFeQK6NLHj3T1USMwZGXWfmCa2Nkc
	/C8QYwY2eJg04kvWEflaHBITU4Ud5DHkW25WouXu+sCmXqbGbdb6nDLYHC80iq3HibwAlTERezn
	BQKGroleZoIGPWOqFiVrPfKNDaMXRbAIOuwBoFuZHzy9q5sjU8Ek6ADnwALZbw1+SRq3UxJLcsc
	EokB2ThNyMoVFEAqim8QLlBh48aS4ZPsPIYs9lUog6O+JBqrvCTGVrM9xmvRFMgFGVu4SHL8+7u
	/JPO7flyfCtvhIcGLrdbJtkUR08BI8P452SlSCl1Gbcmm3leNBCXsemx49t4EDHfVdaTDMFp9R9
	diIj0E9GMHxBaucBoeGPt28NgBmHSFRmvZ0b/UDj8fx1O5E8PwRYIKvkg9hPmyeYf5mzqdD5LOu
	zmEon/YKtYVtHPhBnchS6ISw==
X-Received: by 2002:a05:693c:8952:20b0:386:c6dd:261e with SMTP id 5a478bee46e88-389bc38b86emr2333886eec.19.1796823689377;
        Wed, 09 Dec 2026 05:41:29 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:ac50:3303:1047:e03c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc5d03sm8341897eec.25.2026.12.09.05.41.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 05:41:29 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Oder Chiou <oder_chiou@realtek.com>,
	Shengjiu Wang <shengjiu.wang@nxp.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Support Opensource <support.opensource@diasemi.com>,
	Linus Walleij <linusw@kernel.org>,
	Cezary Rojewski <cezary.rojewski@intel.com>,
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
	u.kleine-koenig@baylibre.com,
	Arnd Bergmann <arnd@arndb.de>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>,
	amade@asmblr.net,
	Hemanth Selam <hemanth.selam@gmail.com>,
	Chancel Liu <chancel.liu@nxp.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	Myeonghun Pak <mhun512@gmail.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Wentao Liang <vulab@iscas.ac.cn>,
	Tristan Madani <tristan@talencesecurity.com>,
	patches@opensource.cirrus.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v3 4/4] ASoC: codecs: rt5670: Use devm_pm_runtime_enable()
Date: Wed,  9 Dec 2026 20:40:25 +0700
Message-Id: <20261209134025.1269-5-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
In-Reply-To: <20261209134025.1269-1-phucduc.bui@gmail.com>
References: <20261209134025.1269-1-phucduc.bui@gmail.com>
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

Replace pm_runtime_enable() with devm_pm_runtime_enable()
and remove the redundant remove callback.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/codecs/rt5670.c | 23 +++++------------------
 1 file changed, 5 insertions(+), 18 deletions(-)

diff --git a/sound/soc/codecs/rt5670.c b/sound/soc/codecs/rt5670.c
index c34e7c590c85..98fb43f04a3f 100644
--- a/sound/soc/codecs/rt5670.c
+++ b/sound/soc/codecs/rt5670.c
@@ -3315,25 +3315,13 @@ static int rt5670_i2c_probe(struct i2c_client *i2c)
 
 	}
 
-	pm_runtime_enable(&i2c->dev);
+	ret = devm_pm_runtime_enable(&i2c->dev);
+	if (ret)
+		return ret;
 	pm_request_idle(&i2c->dev);
 
-	ret = devm_snd_soc_register_component(&i2c->dev,
-			&soc_component_dev_rt5670,
-			rt5670_dai, ARRAY_SIZE(rt5670_dai));
-	if (ret < 0)
-		goto err;
-
-	return 0;
-err:
-	pm_runtime_disable(&i2c->dev);
-
-	return ret;
-}
-
-static void rt5670_i2c_remove(struct i2c_client *i2c)
-{
-	pm_runtime_disable(&i2c->dev);
+	return devm_snd_soc_register_component(&i2c->dev, &soc_component_dev_rt5670,
+					       rt5670_dai, ARRAY_SIZE(rt5670_dai));
 }
 
 static struct i2c_driver rt5670_i2c_driver = {
@@ -3342,7 +3330,6 @@ static struct i2c_driver rt5670_i2c_driver = {
 		.acpi_match_table = ACPI_PTR(rt5670_acpi_match),
 	},
 	.probe    = rt5670_i2c_probe,
-	.remove   = rt5670_i2c_remove,
 	.id_table = rt5670_i2c_id,
 };
 
-- 
2.43.0

