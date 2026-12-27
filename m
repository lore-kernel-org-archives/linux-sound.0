Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798399293;
	b=ZunlZEYpWnja51kXakzsPlD6VCNdEaNhL5bIN6A1VYK75vgM2FIt4YhOWdKV4onGahuz
	 VgRdHB59QwBmfTRnkQN2JN55wome28a/eTi2tQV/6KZzHNeQvD8y7TeOMmXtIMsK4HSOF
	 oxYYnTyZnwk4HvAtj6zGUm//AdGeyxzltEFPIzSwpcVhjbQ5+jGaktCmR2rI7KaO7+pLu
	 7OO55NnNon88vZdddYzFJMzxw3ZqTLUSqM0aD9es7noUtoXkeg42tjOR2XbNd04EelLif
	 lxXFrsURtI2CZd4i24g7Mu8lBfNNAKl3wShyrRy41PTnShbB0jBR1TMe9Zv4NnuDHBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798399293;
	h=Received:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=CzPbw2FpfLa+3f1fZZn2awRJkitAyvj/FoDxaufEHlY=;
	b=xmkxHi2ISKyfJCSoPySm5y9chGA1QQslSoLCifbrMUxVw5ecbCBghcujVEJ3ZqpG1bdJ
	 nGrUJDKveFT9KmDKdpiMQauf2hK9Jz++huIz2nUkgIx1oRexF+Zv3dlP31u/966kRpaEC
	 gHegaguXVO7hwPD9mYqwdYn6TskNt7Pb/oDYOh7mKSDG97Epb1LLBrQiRXrcNmiQjl+9p
	 EtWxUf8h10NUEfdwmOVunRdJQ8hSXM5cBY4THru/kiJhqzOmCBs/N+9Y5w0k2goXFR/i+
	 6fqbdQkXy+X4DDmsjCzM49cLnw9//eUW+9jsntn+lMoqOQWs/wUhoJrQDrP9UUoNY1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dsTnhoYn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED1C8606A31A
	for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 19:21:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dsTnhoYn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 957371F000D9;
	Sun, 27 Dec 2026 19:21:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798399292;
	bh=CzPbw2FpfLa+3f1fZZn2awRJkitAyvj/FoDxaufEHlY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=dsTnhoYnwNAqxQjoapKS5YQmM1Wn/ksCAISxv44jSjnl/ATuZQmbV+0CJAYFStRdt
	 V6LfnZlInNNqOEbKQJwzR9Hq5tt+iv/MdQKeWoOjb2h24tjBz/mtum/U3urpwUj4Yz
	 EN2xbqllzo/vSbwcKX9KXhCWTNN1QPMl9orYr8A/usn58luyeE+rV5Rz8ltRvIJyGd
	 mcPq0qtJnNy2CA+jb24wI9JI9Ou9iS8CdAEzhuuUCQWMoAlW2kq21uYIwtq/x7Dyyk
	 G6ROfpQOGq1rrxJqztd51iYXDR4iomT6Bb5HWqmEE7xxyspsDW5eS8DtExAjQY4mGh
	 LwAkNEWHYKRow==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 15E9C411B3D7;
	Sun, 27 Dec 2026 19:21:30 +0000 (GMT)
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
Subject: Re: [PATCH v2] ASoC: amd: yc: Add DMI quirk for HP Laptop
 15-fc1xxx
From: Mark Brown <broonie@kernel.org>
To: Raunak Singh <raunak1234singh827@gmail.com>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
 Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
 Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 linux-sound@vger.kernel.org
In-Reply-To: <20261227165941.197050-1-raunak1234singh827@gmail.com>
References: <20261227165941.197050-1-raunak1234singh827@gmail.com>
Date: Sun, 27 Dec 2026 19:21:28 +0000
Message-Id: <179839928893.962067.9697085907318429722.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=367; i=broonie@kernel.org;
 h=from:subject:message-id; bh=ma57jJ3N8/8rIyDxIcgFvQeHrxa2Awr4Mc8qKEbUESU=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLINUy2TsuXjfs67l2USnjLvn+B/w78PRE4qJ2g4f9dQO
 L9Yka24o5SFQYyLQVZMkSUui/tlfcnrNXwHF7bBzGFlAhnCwMUpABN5uJPhf309Q/5XS0l5CaeD
 9in9U7Y8etxr62dRvGzThOkGIaEnlzD8z5py6MGSJ8s4LrlN2PPx60ol1qydn95cq2Hf//HF31s
 MzIwA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> Enable internal mic on HP Laptop 15-fc1xxx.

> +	{
> +		.driver_data = &acp6x_card,
> +		.matches = {
> +			DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
> +			DMI_MATCH(DMI_PRODUCT_NAME, "HP Laptop 15-fc1xxx"),

Is this needed with the recently applied c3b376ca7fea5 ("ASoC: amd: yc:
Add DMI quirk for HP Laptop 15-fc1xxx")?

-- 
Mark Brown <broonie@kernel.org>
