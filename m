Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938638;
	b=HOPvvpika9vuD6zIHJSAfaZr+7MnI87MJqoOq+sG10ejr3Y1vquWcE+aHVAQzxsI+2sH
	 iMCXkNbL1szllPO6Z6NScFmKyJVkHbBZuMtWKz3bc4sV4ZUL7l3wvfoAuvtN3ZjOA91Iw
	 T3XqDPNr5lb2PGZI6Ffl+97XEsJThBIGMMS5xszjjM7XLy4xuBSIzh6tpFVjfCKHax9BP
	 y9lvCimbZdzo79bfMc2G0vEbtjg1HSK1NVTyUxAJZk8VYIBoXaYc+MrFtoG8OvvlID6sc
	 v27WoTJPbTe2HC+VgCkkHAKjgro8GbyhGfyEiyydMJdNvD6Lody9OaJFslaPY8qzHyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938638;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=jEnhqZCbaZbM1gLfvgPjLVYZPqlS+ClbwD4krlaR+tM=;
	b=PdEx76WJKA3vnnnhN3Z/0msum+fF6Ku590W6K1qd729FMlkyQNU/zj1HuFw7eXMyLapF
	 dytzSj72AWGsdjJN2YT+GaWxot2bB69aq043KO4rTMEllkAySszbjRLCGKSUkyy9cMO0C
	 X6OrMlMD1f+UnR4RBzYitm2or5QoMmhroYh89JOo5lkpjiyzM3KEsk7II+bhirLPZB0Fc
	 v+gVC8s1ZvYFecKy0n4RRmtHGLGW7FbXJn7VW4jbDgRGqabUybvMQjTzG4I+g+KwhJieP
	 pW15obruZqbDLmDD5O/5Okc2AEJYrELFqef4PnVOc0TyeQprUWfa77Mijy3g7bCueiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ahBfrMqR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D96D8606A337;
	Tue, 22 Dec 2026 11:23:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ahBfrMqR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1E491F000D9;
	Tue, 22 Dec 2026 11:23:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797938638;
	bh=jEnhqZCbaZbM1gLfvgPjLVYZPqlS+ClbwD4krlaR+tM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ahBfrMqRjADYUFR67O/sky86qZ0ncoylmWMVIZMNorXp0ZdXepyzrm429whG4DoHS
	 2FB5/WjAgpQ9us0TFMBi4iutN+HYTH2CsIg8sf0je8nPHqI/qeh/SlZHxqLcQXx5N8
	 TdXL/Eye36g6YOJ+qpO75jabRkmRn9ZXWunL97WrBXMEBxE6y1dg0MO31vlzFB3zO1
	 5r2cH63cHZwdNgPaL4ghYMWUTzUsc0rSVZz+A5DBVI1oz93OSgaRG5W/UntSUykUlQ
	 5xnAWRYv6THcvl7KrFIQ+UNeCijIckFaxxz29KwIGS2+hjxn0NTQKfiOFhmDMisgrO
	 KESYAFkcQuphg==
Date: Tue, 22 Dec 2026 12:23:55 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Shenghao Ding <shenghao-ding@ti.com>
Cc: 13916275206@139.com, lgirdwood@gmail.com, devicetree@vger.kernel.org, 
	baojun.xu@ti.com, krzk+dt@kernel.org, broonie@kernel.org, k-lu@ti.com, 
	conor+dt@kernel.org, robh@kernel.org, linux-sound@vger.kernel.org
Subject: Re: [PATCH v1] ASoC: dt-bindings: ti,tas2781: TAS2573 product link
Message-ID: <20261222-curvy-lyrebird-of-management-8ccdda@quoll>
References: <20261218232048.1318-1-shenghao-ding@ti.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261218232048.1318-1-shenghao-ding@ti.com>


On Sat, 19 Dec 2026 07:20:48 +0800, Shenghao Ding wrote:
> Add the TAS2573 product page to the list of device links in the
> tas2781 binding description, so the documented family covers
> TAS2573 as well.
> 
> Signed-off-by: Shenghao Ding <shenghao-ding@ti.com>
> ---
>  Documentation/devicetree/bindings/sound/ti,tas2781.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




