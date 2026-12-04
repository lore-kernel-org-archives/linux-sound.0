Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383385;
	b=rC1bRo4U6F3eTajUuKTO2Kl8VTYRnQZGN8MxTsrPZKLNlZkWvw8ZF0YAlj5EMzr+3iW+
	 DbE2I+pbFR4N4VfqZsaRhAKLaVH4K3DsPTlNsar3oI6RuAYa2KJRZvgChm/dekh6V7L+Y
	 ccFTbBa8q+wFPagrlMygUjzAYTJQ1+KiRcmXMXvV5i8iQtyk13jJraFfOhKu83NRxdwm3
	 Hll3t+5g5JhUo/zpGcsyiqzr3c2bys2i5CNX0o5uJXb9funal6thoV0uksJAgKguVakmN
	 LKkmQ3Wyl1UduzguqKCbAZho6+pOtAq5RNLKZmaumAJdV/ZyrL3urDFVivAW4ldPPWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LlD630t3se3ZtNIBjTqYbEDpI1U6+ngFlfg6M+AyUpY=;
	b=Lm68tx/zWsS+cW+RgLuoHHzqXaDp52pKB3IJ9q1C/vV7+VQUHwgsyUhGS6yG+iSv1fOK
	 QGfAnJ73gQV7RJtQJp39FdCiN/4fysjpDASVSc/QWPQQHZ1/JtAzimfjsTCFLZ69AWKok
	 xO8WygLwXaIIYndvTubocZNa/icCxtzM04XTyZ4VacziG8xlZIGiqxCc9ZIF6lBYAxTlK
	 nMeOeZrqnbGEFRJHv3LhOKX8RbN++u+r7as+4uDDrGM6I0sgBlbdirPMN/2wgCUeq6aCa
	 Id9/n6Xcol0MY5RnvFmx5vZhWP+zZSUkAR3xF/ZrxYQjWKmZ3EXGAU9otj6XuafFqxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eqvbKycH;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 875FD606A32C
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 11:23:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 875FD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eqvbKycH
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b40f4d4b5dso459148a91.1
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 03:23:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383385; x=1796988185; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LlD630t3se3ZtNIBjTqYbEDpI1U6+ngFlfg6M+AyUpY=;
        b=eqvbKycHQbzlxUU5YcI/febuxNNV44AsPbkKBmK5EVJBHte13PESjsEQmxW31Sba6I
         Ios8m4ReeflnHqaCkQZD1B9Xce+EMAxYIJbxmWQWF3N3A6xgA5JqnT7e6l7gmwnTawPD
         ZGyCgF7e+I+8ko+zYOjBLIcMxAY4LcKCtHZjXRvoC0Vg6svJYLkh7nBIVqlUJ2VJDV/D
         wsMQvLHlebVhiFarYXXMsT2OiohgIQh76NAUPeUG9frki99pjOgyTXqmwooHNvmNk0xn
         6D7lGzBz0DcXANNV08wsTbtN0YfVijG8xg+gNw22Sl/8kKYaK/XDazXakdKfNv2XdsE8
         UGTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383385; x=1796988185;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LlD630t3se3ZtNIBjTqYbEDpI1U6+ngFlfg6M+AyUpY=;
        b=DVedkL/hydmDtM/J11TEUigpj5TeGXYQisjwOeXD9hynoYF1JHXJPPbrQh56q8QWsM
         /Zlj4Gms7aW+jB8QSDudF+yqiOA0DhPf1Oi30xaER+qbAeOQ79lo8JS2+6x2GI1nip20
         S40IE5uPGZznd/x7bHvtfTbXJj/Oy/vsrVDRd9ctsst8IPpIfE++rDZ491whgYALImdg
         ky1DQ0f2onrVCKvutZyEG/1BuXOszRGqQPuMw2KcG6Xoz7T0YBz1KGLNb3lWlQvomKRs
         cTQTjgdt8PLHBTMiJzyIGV7A9FHSMpN+qJ9/Wxml9k1wAIG8VCZQstbdltBvvXhUBQ26
         iaDw==
X-Forwarded-Encrypted: i=1; AL+hErHvKb+lpDEO+tNRoPtoWa7NzVWf8c097Es0m38nA/aFwycXzxakGD4M4DULCI7fVqjpJW/3OJCH32qfXg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEhoiUubD+dRlhJRMIJvXx9F7NeMuUSGc9AFkYv2HCGVDrbdLHt
	usxKhcSWzzhJVpVrjENY3vTYLWWV8BssN4/dGYXZ+Aak1Clww2iIinR9
X-Gm-Gg: AZFdTZfsJiZZ27EueoOAEtBn2f87rrOxsWCwBX4rk6VBr4i46QQ2D3ZmBlDlM0k+gHl
	tbDaPbTF3fTOizSG5untxLzPOM2rET2t2j2htypeZPrZr3zVEFg2U/J39hE5eTUCSx9ouXpNXNs
	GgTmQGGKCW8WBa5olceSysd6pc0WTAmEMi9UrHXPC1fAb1R81t1gffO6Feh2wsyvxu2juVQ1+eh
	jiAW7dPRVXyF3igxYDj0lkqaIQ/cqA8U0Gg+itVSoqua2ajSfXzqMPpZwSJv8crEpnQ+DbQVz5G
	WG1qHMLFS5oS2lhkVxgU57O4Xh/OVpkS9B6A32kSg4kodZqLeDM2JoHBOjur/R/ahSkd2Ro2hve
	KQzSFl0lnlAW4CdimMLlcHw6Q1CKulzKVC89KtP6ARaeO++VkAjtLFsfh9wtbYFNmrro0vAEKUB
	mfKxrW5214Ef+Hl7B8gbHypQ65BRaPFG5B8j7i4ny3fxSWzHLxzwXtSNHqdGh4Th5A+H6hJeB6V
	9WBnE5hK/+q6cCN09+p9X+e8F2wsV26OsgdawI0kzBrJFgM6lPaB3MAC0pmd7DRirTBs85bvAdJ
	OrnSmLMuZ9uqWopcXn6n/qE/JBMVb9ZuOa9UPPh8/ybrBu8cCtTgxAdTxKbDmYzNjIX0QKZUOsz
	2APMfhXB1bHkS1MElg7PHC/m+z7HKpb8eiUFqaM0hLuT114YNHtDRkDaqcwZTx/XeIg==
X-Received: by 2002:a17:90b:5346:b0:3ac:9c37:942e with SMTP id 98e67ed59e1d1-3b5e065799dmr1611726a91.49.1796383384731;
        Fri, 04 Dec 2026 03:23:04 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d911casm9273523a91.15.2026.12.04.03.22.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:23:04 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Sheetal <sheetal@nvidia.com>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Kees Cook <kees+treewide@kernel.org>,
	u.kleine-koenig@baylibre.com,
	Danilo Krummrich <dakr@kernel.org>,
	Rosen Penev <rosenp@gmail.com>,
	Piyush Patle <piyushpatle228@gmail.com>,
	Chen Ni <nichen@iscas.ac.cn>,
	HyeongJun An <sammiee5311@gmail.com>,
	Anupama Kunkulagunta <akunkulagunt@nvidia.com>,
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	linux-tegra@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 00/11] ASoC: tegra: Use devm_pm_runtime_enable()
Date: Fri,  4 Dec 2026 18:22:09 +0700
Message-ID: <20261204112220.63695-1-phucduc.bui@gmail.com>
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

Use devm_pm_runtime_enable() in the Tegra drivers and drop
the corresponding remove callbacks.

Compile-tested only.

Best regards,
Phuc

bui duc phuc (11):
  ASoC: tegra: asrc: Use devm_pm_runtime_enable()
  ASoC: tegra: tegra186_dspk: Use devm_pm_runtime_enable()
  ASoC: tegra: tegra210_adx: Use devm_pm_runtime_enable()
  ASoC: tegra: tegra210_ahub: Use devm_pm_runtime_enable()
  ASoC: tegra: tegra210_amx: Use devm_pm_runtime_enable()
  ASoC: tegra: tegra210_dmic: Use devm_pm_runtime_enable()
  ASoC: tegra: tegra210_i2s: Use devm_pm_runtime_enable()
  ASoC: tegra: tegra210_mixer: Use devm_pm_runtime_enable()
  ASoC: tegra: tegra210_mvc: Use devm_pm_runtime_enable()
  ASoC: tegra: tegra210_ope: Use devm_pm_runtime_enable()
  ASoC: tegra: tegra210_sfc: Use devm_pm_runtime_enable()

 sound/soc/tegra/tegra186_asrc.c  | 12 ++++--------
 sound/soc/tegra/tegra186_dspk.c  | 12 ++++--------
 sound/soc/tegra/tegra210_adx.c   | 12 ++++--------
 sound/soc/tegra/tegra210_ahub.c  | 16 +++++-----------
 sound/soc/tegra/tegra210_amx.c   | 12 ++++--------
 sound/soc/tegra/tegra210_dmic.c  | 12 ++++--------
 sound/soc/tegra/tegra210_i2s.c   | 12 ++++--------
 sound/soc/tegra/tegra210_mixer.c | 12 ++++--------
 sound/soc/tegra/tegra210_mvc.c   | 12 ++++--------
 sound/soc/tegra/tegra210_ope.c   | 12 ++++--------
 sound/soc/tegra/tegra210_sfc.c   | 12 ++++--------
 11 files changed, 45 insertions(+), 91 deletions(-)

-- 
2.43.0

