Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798087015;
	b=UQv054qpxXKnz6hIVhfGSLoq+kci5nxFUiOORXH2RMGdGujpEi0u/UxO8OrD9pUYyyOK
	 HPJVxrBYMBjio+Wc3VU0UssFClWdmLcb91o0e5fxAnBel5h4pW5OgKVOHVwrhp8s3iAmk
	 +44GOfTrWrCGajej1PnCJZcOZsVVofMcMkwoJp6uNE6TZuBAImkeYKQruKdyzMO7J6QMk
	 uX1L6YLFzkHcozcw+jLMScE5gNidImYCjcm46etKGc9veHTBFYIqQw4OxqzjPSFxMJC/s
	 XxPm5rzy7oBB7aVFWBfoxSlLIQktNdpI2KynkscqAaJOwRNvpuK+Bb0raALDMVksQ7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798087015;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=fWDi/lQBlzEjLx7dxCLLibjXaoma9j/kDFJSb3huMWo=;
	b=CbMQFnnfhjzPn9jkC5qgUNcWy7n/eLR27zRyL/FdWkynqSLEHFqlSfWQRcnwQqOCkYdG
	 kIqj2ACs76hirsNBM82JDAExPYTL7M61ystHiDPkaPJzYUiJnp6WDWwSySVlqt+35nqaF
	 s0jJdFrA+Kx0iRnvO+j09V6k1dRMfeiLj5cb7Pkx2tKWPneKGBkKFNgRKeFxVi39yd9v4
	 /NwHhUVMISByXb7miOe4rmeBBqstl7zsP/W9T1K03Mw3ZrOmwiloWTMeFju2RU1GrbXGD
	 UZLWwUaPtSk3LwHX98M+AD5siw5QIwEFuxfBlXS3l5Yig5znztnqsqkyf2mFUaxOr2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jWR8HSCY;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A5EA606A31A;
	Thu, 24 Dec 2026 04:36:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A5EA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jWR8HSCY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=fWDi/lQBlzEjLx7dxCLLibjXaoma9j/kDFJSb3huMWo=;
	b=jWR8HSCYRiTR8jWOvIWRzzZgeDuq2hGeXs2O/xgaIfJ3xYncBDU3ip2U9A52/e
	TXvPyE4e8iwj5eoY3d9CmqCIgRusnR4TYQlKZBFkz2TyLa+j8h40rVAwhJB7eAO7
	949AdwUVYJzcb6lY6+xMvtr7K2Zk1PlOhhVEnwgURrvX8=
Received: from arm-ubuntu2604-20260523.apptest.webapptest.oraclevcn.com (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wD318YroSxr9uAQQA--.1839S2;
	Thu, 24 Dec 2026 12:35:59 +0800 (CST)
From: Yan Junzhe <yan_kernel@163.com>
To: Xin Liu <xin.liu@oss.qualcomm.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
 Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
 Jizhou Tong <fqwqf@fqwqf.xyz>, linux-sound@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ASoC: codecs: wcd-common: skip the IRQ status read
 without a regmap
Date: Thu, 24 Dec 2026 12:35:54 +0800
Message-ID: <179808695436.154218.10228006734580096223@163.com>
In-Reply-To: <20261224023902.952642-1-xin.liu@oss.qualcomm.com>
References: <20261212-wcd938x-rx-irq-followup-v1-1-11f5c9ed3365@163.com>
 <20261224023902.952642-1-xin.liu@oss.qualcomm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:_____wD318YroSxr9uAQQA--.1839S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUTUDJUUUUU
X-CM-SenderInfo: 51dqsyphuqvzi6rwjhhfrp/xtbC-A9Ze2ssoS+iBQAA3-

Hi Xin,

Thanks for chasing this down and for offering to take it over; please
go ahead.  I won't send a v2.  I couldn't test the RX path on my
hardware, so your setup is the right place to verify it.

Agreed on the Fixes tag.  One detail that may be useful: the original
driver rechecked the status through the codec-level TX regmap, so RX was
covered before b90d9398d6ff switched to a per-slave lookup.  RX still
has the codec pointer after bind, so that approach remains available.

Thanks,
Yan

