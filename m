Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735776;
	b=JtJX56s8fkD+lXwCuUjsbsG8AOzoM1WNqTfe4e6dNbTsXLoNSrxq1v4qxLAe68QrUqkM
	 Y5SIXg92JMJ2H91BVpvzYFniWOJZIt4Jv3My8GidLkb4LcO/aSilOGTcD7JbmgxHq8RI2
	 P42IKThaOWv+/a/fHZd1e0+Ujps8SZY8nmR9DVlbgM8D8IB4/a2E/i21CUTnySMG2lK3e
	 DLe3D0fo2co4QBOwI0iOevpXZHilLlfmmIb7Bjzuu9Angyj6SteGZezGxflfkAylbCui0
	 zxT36oya5Pp4ZiaUfYNouuM9EVvX5bxDwI+PcGJrluBFUndE2byYSZjxh4uEQV5OWmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735776;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=7I0V+4FKwNct6DpTDsjxD1hccYM7+PN6sJOG6eJqc5s=;
	b=UibcnZ/BIAr5BIClfLuMZSMESFrnXk8waLCbWRRIu5ao07+iSYu7tMTE/kQ5wykhBXxQ
	 WzBdzF63rM8Gg/fA+nt85pj4jUSeqk7p3RiJCviCGZEMmjOA+ym/uOY2s/25aEMcxOzsc
	 utJEiBZnNE9a6Elcu7P03Tmh+ZPFLv9gUTOxJLZhngXMq0GjXMidO2gchb5+JU9edI42G
	 riobrcYA4HdgHTI0cP7Opfnu8CrT0udl1W3JtnhjwAyUZWhgQEhq/2lQhwCp5wYl1I0em
	 Ufvy3szh7jq9sj0YhdlxI7kaIlEWENLapicc5Nv+0XCO/cTlEaECgOoN21I60euXJ+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QVklcooG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E890606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 13:16:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QVklcooG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B9711F0092B;
	Tue,  8 Dec 2026 13:16:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796735776;
	bh=7I0V+4FKwNct6DpTDsjxD1hccYM7+PN6sJOG6eJqc5s=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=QVklcooGZfzc2SKx07P8ee3/1wLC2IVqdPACYyQSpnhkPLiQPH4lBMKbPfFm1OKBl
	 6c7IHH5gAwQcevRwz8wOnF5l1K7e8NKpEoAUyZjAjMlcaCGu8yrXGzSLJ+aEhyq0Ms
	 q23p6Fqlmk/T1lHf9rbeO4WBUVh9DbpIs4WJhJ8lD+orz0CNwwL93JWhjP3x6qaZId
	 Q+tr6vw/Lpgzvc85slu/8RdGykYsIjo1YJgHN8P06khqLPdHvl9e8Ssq1pF+kYyluB
	 ihD4xuIuvH1YakC464ybsY9hiKRSK9k4FeplQn8GD+GEeHlN36CwgcG6v5z30JwgZR
	 oJLuHOLEdqe/w==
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
Subject: Re: [PATCH v2 6/6] ASoC: fsl_micfil: Check regmap_read() return
 value in IRQ handlers
From: Mark Brown <broonie@kernel.org>
To: phucduc.bui@gmail.com
Cc: Mark Brown <broonie@kernel.org>, Shengjiu Wang <shengjiu.wang@nxp.com>, 
 Xiubo Li <Xiubo.Lee@gmail.com>, Liam Girdwood <lgirdwood@gmail.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Shengjiu Wang <shengjiu.wang@gmail.com>, Fabio Estevam <festevam@gmail.com>, 
 Nicolin Chen <nicoleotsuka@gmail.com>, Viorel Suman <viorel.suman@nxp.com>, 
 Chancel Liu <chancel.liu@nxp.com>, linux-sound@vger.kernel.org, 
 linuxppc-dev@lists.ozlabs.org
In-Reply-To: <20261208111208.58926-7-phucduc.bui@gmail.com>
References: <20261208111208.58926-1-phucduc.bui@gmail.com>
 <20261208111208.58926-7-phucduc.bui@gmail.com>
Date: Tue, 08 Dec 2026 13:16:10 +0000
Message-Id: <179673577059.6344.4425470136811015300.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1319; i=broonie@kernel.org;
 h=from:subject:message-id; bh=+6+TuXIvls0dYqeaSHmlEHMbXoPZ+lFjiwUM9/ukUn0=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIlmKX13zQeZY6weD9Hiv+peM7p13ubWwxnf7+SZ3ha+
 AjzgncHOkpZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjCRsCRGhmXHM16/Umle/6Uu
 q05r/vRppmVHvi1TeJEgfv9UfYLpq2sM/+tz6v5uu8deZ3dw/8tz3esKZ/189/fDhr3ME/2/tNU
 qhvEAAA==
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> The IRQs are shared, so the MICFIL interrupt handlers may run
> while the device is runtime suspended. The regmap is then in
> cache-only mode, so regmap_read() may fail and the status
> register values are used uninitialized.
> 
> Check the return value of regmap_read() and return IRQ_NONE
> on failure.

> -	regmap_read(micfil->regmap, REG_MICFIL_FIFO_STAT, &fifo_stat_reg);
> +	if (regmap_read(micfil->regmap, REG_MICFIL_FIFO_STAT, &fifo_stat_reg))
> +		return IRQ_NONE;
>  	regmap_write_bits(micfil->regmap, REG_MICFIL_FIFO_STAT,
>  			  fifo_stat_reg, fifo_stat_reg);
>  
> -	regmap_read(micfil->regmap, REG_MICFIL_OUT_STAT, &out_stat_reg);
> +	if (regmap_read(micfil->regmap, REG_MICFIL_OUT_STAT, &out_stat_reg))
> +		return IRQ_NONE;

At this point we've started acknowledging interrupts in the hardware so
IRQ_NONE might not be appropriate, and if something suddenly causes the
regmap to transition to cache only in the middle of the interrupt
handler that seems like an issue that needs some more careful
consideration.  Note also that we're not checking the writes we're using
to acknowledge the interrupts which 

I think you need to hold a runtime PM reference over the interrupt
handler, anything else is liable to get too complicated.

-- 
Mark Brown <broonie@kernel.org>
