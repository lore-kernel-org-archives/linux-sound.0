Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796319270;
	b=1RAYa/E15vgXoGB/KkXsbPn4attnOk43KHyTgaoWMSpV3lOPUF6Q7K8RKZdXLmDtl3PT
	 EMy8tbAmM6D7/gIIt23NCS3GnB3eG+sXzURAybJCNzmLgb6l/AaxG6nDduQ1nJfgXpVlH
	 k8vthhvqxL6sElAsEev93bWnZJbof94PbkssCOYxkXm4NlSB1p9Ioxo0qPmRYq9qfoZyd
	 7AUyzINw4TSrgvscFpWtddBCt6vtF4uGEQ6udV6EGFAwXV4Coa/ON5CJ0OwxO23kRtSLp
	 Tj0841PgyxbqGHWqWfraYzMnoE75N9XH0bZndOp1DSccNcRpXz0I/ice3MDJaGWLiAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319270;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=7+jEKiGiW3axlJtDpwe6fw9xSpzWI1UtjUlNLOgyoyE=;
	b=TpXSHIW5b6Ihl9EKPmAK03HQLBaVuyL7tjjcxPaVjZdB3LJ6ZZcbAaP/mZ3F9RK2IIXS
	 uI1iJDi99hQ7KJ85D0rz6H8iTF/V6File3tCo8GwwgTYUfh60ZcZ3ffspiGWzyrbkntTF
	 NFA7maqN0zhoyeUKxcm51wAOSKC6WLtB6a/TPCZ0mWRDNIoxTvlUoe9MpDqvatFLzuiJd
	 HrevGHkkr5u7Lj3nkEZEAAjbgdXOiaCqoi6crweaNmRV5OxXuHixmp7+Cd2OauDEWgYkB
	 BmMDqB1l70RAIYMy12o/+G4/DeZDcDcHUYZneEyK6D4FKH1iotxjOHvpYBC91ke3NMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b1vwtIHh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81D73606A322;
	Thu,  3 Dec 2026 17:34:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b1vwtIHh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C8E41F00893;
	Thu,  3 Dec 2026 17:34:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796319269;
	bh=7+jEKiGiW3axlJtDpwe6fw9xSpzWI1UtjUlNLOgyoyE=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=b1vwtIHh6TYkE1crp1fxH5CJagi22dcGNei3YSi1Qqf0+iLRVjDJEu7jKONmFVrmL
	 wVUMxU8/drP0UtzbH5Wgs1IQunyIjw8IwPm3/Wn8D3JtMZNS5Eqo4d23Co29LKd6u9
	 tlDFqhikKvWTbzW2Z8NoVqkyzD5ndwoY7pXO/0BNMCHOzaz35XAOu2N5LOfcMjZzFO
	 ggir2/VtDZf8Kko/ELat7ME7yWb9mGaZn+9kfUhYvTaRQ2ckouGwxhzNT5qYFj7/ly
	 shesQQ6ZNp1dtfTmz3lwQzP35mRdWrNZZEFugWvqEdue6s5+XCcpvDfr6paeh8if1x
	 f4XmCYLOnX+8g==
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
Subject: Re: [PATCH 3/4] ASoC: codecs: wcd938x: check component match
 allocation
From: Mark Brown <broonie@kernel.org>
To: Zhiqi Zhang <zhiqizhangg@gmail.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20261130074502.98224-4-zhiqizhangg@gmail.com>
References: <20261130074502.98224-1-zhiqizhangg@gmail.com>
 <20261130074502.98224-4-zhiqizhangg@gmail.com>
Date: Thu, 03 Dec 2026 17:34:25 +0000
Message-Id: <179631926505.72655.17101962038783615714.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=903; i=broonie@kernel.org;
 h=from:subject:message-id; bh=m2MhGSwHaunAmEMDh3LpN+bC7+CkdysvU2aJmYIPJKY=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIFVyh5eV6eVn7dfo743m/Ca1SKJqp/9HfK8vZnmRB/W
 r5a6eTDjlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAEzkwAlGhpk9JQyrZnL9faA1
 cUar9DOjFe0pF1e9iL74IEdG99XV75WMDJvz+EXfGS1doSYQuaWowPzmx2WFJ1/zn3dglag+IKH
 YwAMA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> component_match_add_release() reports allocation failures by storing an
> ERR_PTR in the caller supplied match pointer. The wcd938x helper ignores
> that state and can later pass the error pointer to
> component_master_add_with_match(), which dereferences match->num.

> The failed add also does not take ownership of the phandle reference
> passed as compare data, so the current rx or tx node must be released by
> the caller.

> @@ -3457,6 +3458,12 @@ static int wcd938x_add_slave_components(struct wcd938x_priv *wcd938x,
>  
>  	component_match_add_release(dev, matchptr, component_release_of,
>  				    component_compare_of, wcd938x->rxnode);
> +	if (IS_ERR(*matchptr)) {
> +		ret = PTR_ERR(*matchptr);
> +		of_node_put(wcd938x->rxnode);
> +		wcd938x->rxnode = NULL;
> +		return ret;

This needs to clean up the mux selection as well.

-- 
Mark Brown <broonie@kernel.org>
