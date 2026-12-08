Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751358;
	b=VSFBlrzMZH1kKdezXPdkK1uamxqA2diAYVlPXKVzkFt9GLnLFm0YnYhZuqS/uRQ2URLw
	 RgJN5E7yshb6yRjzEq3Cy8jysAsEzPSUNEzaKSEqqL0Pqp1OuOhHpQln+xHAAafQo4Ho+
	 Ih43Pyv470Xfx3uFsNaWIDSFKS0HOY69KlqTqiKqkWRoYT8URG7a3ZzFePdgyGcQ11jJA
	 67LJY9E3wi8/sk4Ghn+ONGw28IMhJFWUY8j7JgEiOk/TqlpmoSjyU9bTPkE+tHnzIaEoH
	 QoNb4qBL0ZLpoVL3vOHYUAUaDi6kz0rvmeEEBRNF+qcDaL3RSnTSD59zgO3En5PO5/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751358;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Bc/+L+Zcrk8gnGBwQCdH9KU2jlqL5iLZNJ5tFIKkQtg=;
	b=NLCionS3ohwuQAE7HQZHX0Nkrox4QXKJaQkmE3yHndgEanK3W+J9LPU5hYNT5ZWgRH6L
	 zuB2u1N0Gz44fpfuYPfDP5xy/7i0mfMemhm6OAmcTvh9FcA3vGn5wPlLlr8xzz1RWT3is
	 RXhigyCcTt0+7wAzLlIZdn/uCSqDQ0OmmBcO1FKKxY4FutfYITvGGaakLogQqnBcW+q52
	 toFc4pLpB25M0Rn9AeZU7cyL/WjIrp60zO4XLU6EayUpExJQ/uax0RMk4QjcZATloQUSj
	 vXaMtJGT3kzFyTBL6xkkPN847lgvXvuLvtnY7u26xG+oO1ECtYrzlDplSUYsBi5D+KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O8SeFMAG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3278606A31D;
	Tue,  8 Dec 2026 17:35:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O8SeFMAG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD4B21F0092B;
	Tue,  8 Dec 2026 17:35:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796751358;
	bh=Bc/+L+Zcrk8gnGBwQCdH9KU2jlqL5iLZNJ5tFIKkQtg=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=O8SeFMAGyLaZzywXvsGiGQO1frVLx9hUHH7Vfr/JlJ2AmFWGAvIdRsKKjHg2f7yEe
	 R2+DRtZ3xl9o7ZhMTSpD0bTSMrpOqrjZTBVXq/fjaZEQFWT4Vrnd0RGtuo/Tn42xF/
	 oF8Ud5E5nXz7cfpM7unquLDxonQ8HILJ4BRrRV2u91vQ2OEt+ss+oS0if9CxZobiWU
	 HfENQ8I0ZSl3AELK8klb7xnq4xcMg/bBCsX6kgBdlA9gsLPbllVXMTrYNVNsg2dCT7
	 68d/eUHWn3KTHK9MRueG1pZZLQT9qpKc5er+jnMtSGH0UgxAhrUSVIE7/R+2O8R7IV
	 1zep7zaUggxBg==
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
Subject: Re: [PATCH] ASoC: codecs: nau8310: remove unused variable
From: Mark Brown <broonie@kernel.org>
To: Manuel Ebner <manuelebnerli@mailbox.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Neo Chang <YLCHANG2@nuvoton.com>, linux-sound@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261208172350.2308855-2-manuelebnerli@mailbox.org>
References: <20261208172350.2308855-2-manuelebnerli@mailbox.org>
Date: Tue, 08 Dec 2026 17:35:48 +0000
Message-Id: <179675134864.6344.7913846705272059260.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=331; i=broonie@kernel.org;
 h=from:subject:message-id; bh=OhMnwT8Tfegbx8ZWYo5VI8un19kxrEGLs84WIOt20aY=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIl7H/HLBEPi5nztWFRjnTW9y86PduEt/gvPcj5KvVL7
 hKxp89rOkpZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjCRL50M/33in8Z3pq8863uU
 Y5bXR57tCy5//qY0a8XGZsmN/3fnq3cw/Pf7IbLr8/Rjf5+dzeBQL/AvuGEb9mBRzPnvpgu1Xba
 Gy/EBAA==
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> Remove unused variable ret. Reported by coccicheck.

> @@ -1311,7 +1311,6 @@ void nau8310_software_reset(struct regmap *regmap)
>  
>  static int nau8310_dsp_fw_load(struct nau8310 *nau8310)
>  {
> -	int ret = 0;

> -	return ret;
> +	return;
>  }

Did you try compiling this?

-- 
Mark Brown <broonie@kernel.org>
