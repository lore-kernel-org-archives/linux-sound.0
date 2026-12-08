Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728301;
	b=hc6pLAmeBVS8pPNsDpbBPnI9yNzKXsGXewHeMM5qcYBJjJlGQWoI7kPH6xUnqV+jTcen
	 Eqplj1rT2UYVT6uJ/J9vSu5zAFtXuLsBgdv0fO8Dl/GyeOZwEOkih6KAeVszN5Vs0Cihv
	 edct/RSZMI2YiGFUQVLb14ILC/YIT/E9F2L27AlBrym6UnuHwFGlcZ7Bkn2mN+Yqxs1Zw
	 4GBrlRcLrTDL7grUxnwUC9S2VMSsTXXbl2CeAHbRU57DMWJsSJ6AHCitDgLXKl83qEauW
	 +0WaXarLdN96yXc47sy/Dk0XkJOWneUDA5t7HigxzU9vS79zl40aecJpLWPQaSr0irg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VzyUCNJ5pemGSvHxywLwcc87BsBzyjOPtUPMvosT8JA=;
	b=G1oCXMAyeiaU8Q/+Y+wt1IXdoBpbL8Amr8dVp5X/v1KqDe8W/9HD0YnS05QsHbTJL8y/
	 ikHVPX6G0SW6swiSnOmPdzyb3sL7SbxWyLtONNDZbrsrPna1OIkdUEQI1OupsBfQqBQ1v
	 Gy1fI6sr26t8BrPqOMCYoDuz99e2eq/xSA/v/C/z8bH30BTAT8ekEthx0kT5r2vabE8Vu
	 xjMHyYYCZEJaWuZHxvqu+lXVouhNeHtINu4zbHGxWUqj1CzAnP4ABwQHAc0tOuS9KSQPx
	 TlFpWClARpPVN/RMd76/49ZCKW6RY3uhmpuUyiIeV6h188kJkg+pS35p9VXgdX9/jpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RsQweTFY;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F413D606A32F
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 11:11:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F413D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RsQweTFY
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8b9c51097e2so1781481b3a.1
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 03:11:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728300; x=1797333100; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VzyUCNJ5pemGSvHxywLwcc87BsBzyjOPtUPMvosT8JA=;
        b=RsQweTFY0Dbh6BuQK+tHTHFndHezwwlurjQYydBstewY7ASJzmTrNF7O4wySnWtQhw
         WPMvX6uWbZRTyrqdQhkCnfS9Y552A12PyrhyYPdGsSGK+y3z5Pmtuyf8IjuvbXWigGR+
         AE4Dg97/OuOJgpuENEf4Ajum9WWGP+NN4Kes9oqdU9/nf+nWipvXm8f8VMysaOlRrPEt
         89cvJgHcXXiH/q7fFR0tKVumfDxxQOW9YduarZD9H6W4MWkH2iv2gcWtNTjGWRMSivTW
         qcBidHdV3IU0EuRtDzEzfeALYWcAFn4zX+Qwoih2mDQuxx2Lwgj57XnE8tHTdoPPzQA9
         MFEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728300; x=1797333100;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VzyUCNJ5pemGSvHxywLwcc87BsBzyjOPtUPMvosT8JA=;
        b=dLnoiyZ4Yjeof1YbhaiFjD2onNewHbgdUPDydDKHz++P+VDBJCljik0XYmTfCJIWtK
         RMW4neFUpuQYkiBOc5aOkHw0+8vKsJxH7YpqTrbM6EF3QWXaPRzg4FUpFP8OWyzup452
         FrvxtuMob8UOLbh50CyjIW1R0MxyQ9aKW0SzvFSMt4wet+detnY4oOnDFdCLeWixgRfx
         6c6P55N3wOfuBeDMQM8HuGLcNkgPMAwExyFQiBKH3HKkZ2FRlePoGZDXhXkm47CFaEcO
         p1yCHgEgtHLbACvG5u8Ef3KEwqx1ITsl/owE9DgJGBI9XS2G6Va0SwlLpE7eELIo6/Mp
         5TnA==
X-Forwarded-Encrypted: i=1; AL+hErFZgwoDeLmf9e+WMX359PaBTGdeIWpOGAbuvvMdq09r67wCuUGf1RxfhUNLw/dtDQCMVe2Cd+wZs3e9QQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z94DZZX1WmhsTHrdsG8Kw8iUb7ocrrNcAsPJ4vTk9UQbv7RpBKf
	vzSAnUYKxP/OFDf+8mdH9HGBIttMuR16KTRCvt3S3/giy0dplZr4h5yK
X-Gm-Gg: AZFdTZfwbnTgQOfX+0oPJeIA9UtlXejqZ59300XsOMyqW9ughAtEGU4IcMzp2FuFp2F
	R8HQ0UsVXNFhMu/nKLlhncMF+WI6RyS9P+V1HGutlfmQAOuaD+GPO/oZBiY4f1pyiC2fTEjdRG9
	KpqkUGnKaaPuL/drFhU6SCk40ckIs6ppvS/Tcc4qvRRKTBHLzkYzrQPxxT/X+BACxdgMJEVmzu9
	tuoIgJJwON+Db2RkUX1AOF2Y01pHEgg8B0ocbpuglPooMi8S54CA2HEKEMgF97s31dfGnm/zI5p
	5hUIuTlNKFt3qPGj/yDTrHvJr1WmGwCXwG5fKc6IyW3+p6cKwgv7CLj4ZuXWlabw9LI8BQVF/1l
	nEHrfS1XVOToskVsYmmBh9Z4PvRmEQYXBiq4+/gUc4Nd3a6xldH4iDaT72+0CeoVUgTJMw9YpDY
	UMQ3azo9ipmTim53GdGlzGIfC8L5LfAcaCRw8/oRtkRiPK4l5T5FdaOylZ/uh3XXGQFhOXn6V38
	gHuMHE2U5g4TUitxfA9JzgadMGO2Dton4bJK01wQtjX5oXusvwVMCiKgjivXtXTfizWDwVouejR
	+kEPVDxIR/nHL9bE1YaAwWZR859YdJNMsgSOFCV2Lbm1V9hhAYBCFZwc90h5ko6PKSbjRlL2dXJ
	ym9CreKcBZ6w95FPObM5DXV6K+whV10jyLGtqMayJMmvi
X-Received: by 2002:a05:6a00:429b:b0:8e2:1ff5:130f with SMTP id d2e1a72fcca58-8e21ff514b0mr5048406b3a.32.1796728300147;
        Tue, 08 Dec 2026 03:11:40 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e0daf71c7asm4237726b3a.47.2026.12.08.03.11.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:11:39 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Shengjiu Wang <shengjiu.wang@nxp.com>,
	Xiubo Li <Xiubo.Lee@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Shengjiu Wang <shengjiu.wang@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Nicolin Chen <nicoleotsuka@gmail.com>,
	Chancel Liu <chancel.liu@gmail.com>,
	linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v2 0/2] ASoC: fsl_mqs: Improve resource management and error handling
Date: Tue,  8 Dec 2026 18:11:19 +0700
Message-ID: <20261208111121.58855-1-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Hi all,

Use dev_err_probe() for initialization errors and
devm_pm_runtime_enable() to simplify error handling and
runtime PM cleanup in the MQS driver.

Link v1:
https://lore.kernel.org/all/20261207114353.491662-1-phucduc.bui@gmail.com/

Changes since v1:
 - Add Chancel Liu's Reviewed-by tag.
 - Use dev_err_probe() for syscon_node_to_regmap() and
   devm_regmap_init_mmio_clk().

Compile-tested only.

Best regards,
Phuc

bui duc phuc (2):
  ASoC: fsl_mqs: Use dev_err_probe() for initialization errors
  ASoC: fsl_mqs: Use devm_pm_runtime_enable()

 sound/soc/fsl/fsl_mqs.c | 52 +++++++++++++----------------------------
 1 file changed, 16 insertions(+), 36 deletions(-)

-- 
2.43.0

