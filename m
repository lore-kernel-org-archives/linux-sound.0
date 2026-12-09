Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823472;
	b=La42CIZVke9EbiRbm1Qv0Poov/UpLmcmkKvZ9yjlP1RxNvwnsn3cWj4Tp07aUWV3EMBX
	 JjimTi4yUNlEJipsMGIP6zihXohrFdqU+BQH6zEA/yQ7/lAU4Z9bmLpwAEvYEPlYHGp6p
	 WPP/HbN78neYSEYc6MoFp26mFhGFJB8KwMwcavPx5AAnO0GKRXVMEj0SFrRnHimbRgZWi
	 hdwFnFTHNcHi4Y/rmxPe4+Gp7mukTE02blWX+bhuU3rlZSpcjFJV6Os6jhoXz4L4RUxeD
	 fKQGDLjdiXp2uZmK3XOSaxCdby9jNurkrCcv6eb6xRdxvcfcig3B0/CnKe22xauV7NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823472;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5PglYMJvkpyELJAGZL4//DcE4wBmsJ4W6fBbijXGiFM=;
	b=jH11/rQYxO/Oe4UgJiR3FrIwmvfjP+9AnRfx87f5Mg7QvwSS2o6JAam62Kh3kC4+eFnQ
	 Ain9oAz+2OocBOX/49/UPrS6wwKD/58KpDUiCYHH6j7G8j4GTBgL9Qe4MRxjSqmiNmFx/
	 4mHkjbk9EWcVwTgIxKJNEJevfmn20tskI/XkXlXGRu7u/eJTOEZdg8cF1I9ZximpqsPZD
	 4lwchWfADStq1FgngHydvsquJamyPur2tag3ijUwnhz4RTn1kGi7p4022MjS56aKtOezL
	 I+W2lj/0ef3I9jUHhhiQd7m0V/VPWZpjE/cKJe8an7Li8auWO/B/KEaQ6ySf1NmOh4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qg3q0O0c;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48467606A32D
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 13:37:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48467606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qg3q0O0c
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-385d8a00598so1226869eec.1
        for <linux-sound@vger.kernel.org>; Wed, 09 Dec 2026 05:37:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823471; x=1797428271; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5PglYMJvkpyELJAGZL4//DcE4wBmsJ4W6fBbijXGiFM=;
        b=qg3q0O0cIFKHQ4gN/ELBFuYd/e5E5GC0/fSI8uMZqmTKJYOr7EhmjIZ/w8L6gJ1/ju
         TupedQfB4YJeiH4l8RMMnxWt5rOxWvuozJ7wESos6NsJxnQ/1BhwnxYG0Ofc0p0pY9Hs
         QlQOB63NPK1gZQig0l8Md63GKW/NyNyNCgJHN/K9uxLS9wt5s2i9Z1KHXsReOaw4mSnA
         1ckc1GQOA62r0hwOatFyXavMNN4iQ9JV3LDJibHvohxoC9IOD7SWeFv/F0aLYsV12cTj
         VmwwhWxsufZFOVH5r6sz94dhGuxWmNuGXR1bjlMKVSmhBXbXe4wnI7E73K9j6m7kOYgh
         QcDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823471; x=1797428271;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5PglYMJvkpyELJAGZL4//DcE4wBmsJ4W6fBbijXGiFM=;
        b=uqaA31KgeiZFpi5A1ntu0EEJe0ucsO6JZGd4VBPebX8VP2wwIEjQ4YFz2ahik23t2M
         J6imixtz1yc8dUO4jsLJRcuHCHpJupJYh0EIbyqLIPFZQm6TgDzBt5jMfP/T8qeuE/+d
         j53GR3Wm0LHifOkU1ViPnvg1jNUhhb4kgMVnbbXMp6BdP2ZkbaoIzJ731cVplUkSqH/p
         K3YvAU4q56l5JJ2++v2DOHWu+XUHGDZ+v14PYL0LSWPP9uNJaIMXtWsTecKVB6cypIKB
         zpVbOQSqi3XBTbwIXev/nB1JabO0PBOH57Ijz35MIxp7D9HgusEMIFL5R99x8SmyMHYT
         nSDg==
X-Forwarded-Encrypted: i=1; AL+hErHUIRO+A2b9GojNMRPials1E8dfzLN5D/3IHNDbJs/rji4tW57e+iYD4r33ATI+HH2uAug/56U+pToxHg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFz/4ojbSbRgRbY+wpcIqcylzvYUaPG+LznDF5rHAyJrXC5QMzx
	xAJFSY9VqLUS+Shshx0MVaWVKDtPmGDjUJfFtBD18YrraEqZ3wlvkLZ0
X-Gm-Gg: AZFdTZfzP8TiuVlnfGoHe8gAIwPJYd+WGsUMgjiEfjUB5ZiZLOhJU1OfoYFy3+ElW7J
	VQb53/r3mpHQ0SQrMY/5HPjeT/NpgT/YD6jjoBqNPiFgczdbKKqz/CKELiVovTznsh/I9DiFNP3
	brAaWSw8DnWE/tpJ7CBJ76C9o3MmOnvlZR+lgBib9xX4aLFy6BXJLWQ6gcYi2Iwo2TswBzAyUJy
	HPof+QUaWePB5J1/K9scfENKJ4zMg+2UWeFJll1IrVoD99IHeeKSQqsZ0ojFjOQ+UGycpoWHqK2
	dl41uYdSRJ1avlYMyxOmDiJsPmbYdWt5GBYRFa4QwJDkFrYU4Tn7v1zM5yzOG0ubH/Bp9ql7QwY
	snWbrgmU81wbdeWizIM5toGS5SSYXKMwKbkh6Nqh+bfXFyR4l1capawx9VxLpzkwReAb47kQxsZ
	9B/lKa1C0RSplxxYdpsqzhygIEIjVgmkE0lXEDzm7KxVceJEjoaJ0tIGLndz2uMPtbEja5oQuIk
	sVgrYrjGf0p3d4TgkSFUmb4v/Pw7i9Xy1D+ghENsYOZZ9iRpT8IBkrgNbgqfmeHhqBHSP4mKC3F
	iJa+xop/rDYyrpyyWbxWLDNT2P9dv6gATM8nRaMHKnRXZbdijbtpmHJmNUVSLhzQL4/OBWR2VnO
	Xtbyf3896ruHY4YsoPuA5xWOS+6l/kwSG3zSeDiTyAYTmJq61dTrdZ4SuqTZpSKKniYS+IehMyc
	3OVDSMEf9asniVpC/Xy+Gysw==
X-Received: by 2002:a05:7300:fe88:b0:367:185e:867a with SMTP id 5a478bee46e88-389bc3c1e5cmr2435896eec.38.1796823471383;
        Wed, 09 Dec 2026 05:37:51 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:ac50:3303:1047:e03c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc17c7sm10727794eec.22.2026.12.09.05.37.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 05:37:51 -0800 (PST)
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
Subject: [PATCH v4 10/10] ASoC: amd: yc: Simplify component registration
Date: Wed,  9 Dec 2026 20:36:19 +0700
Message-Id: <20261209133619.1215-11-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
In-Reply-To: <20261209133619.1215-1-phucduc.bui@gmail.com>
References: <20261209133619.1215-1-phucduc.bui@gmail.com>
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

