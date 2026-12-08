Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743974;
	b=0L8o+RIJjVv/zC5bwp1biGbKboF9IBgUiTICYs7sBP9Xk+ieykYJ2Ocdu+4QJmIpAYSq
	 Pv4H4V22T+8ZwPQER6gjYzb5iwC44NqGF+1fG5iu0jo3aQ1hxHuo5MHAtLNo5ZQK81N+Z
	 5+dupyzZN5aXrg/POWI+puKd3H3COzXTzDK4EAke0EWuzAvyd/eTEdVJoMQTDXke32k0V
	 wUa63O+ovmIrkmKBsVIF23Fybs1S1Gc+QFl9M2F0Suh1LNxchFp0OsuxylHt4FLoVb59D
	 pJrkY6vUMUb6GfAXs8j2pnLW/hHld5IvPaqMDrLi86Doc8T8GkNJkipHfbNtY6u4uZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743974;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=s8TRyu1Un3D/LPnsILuHrRON+rq0m4lYEb+xU5xnDI4=;
	b=QB4N3YoKwZvvRT8eVX57GMdtEMGMBnrMwjp6+/xaHqOchNXPZzEC6b4krO58JhrGleSF
	 e8cF6kgnYywe8ZYZbEe8H9m1I/mETPSDdGazTJgW16E1iIasBo7LN/FNAf6o3VM3q9x7+
	 8Vfxi1RJvNCpz/IJreEatwzVnsZFYCo+eh0ni+StIBhoW8VgeHuX8hDVr1Il7+eLF+y5c
	 qqQeh+MHf4JIbQ8qViBLgiQnQzXSrmfHOcO1hAuykHkEsoputCxZuLoekls8Fhyt7B6cG
	 qiKRhq6VhLf1VFN6E0fVoONxm13EkBdq1gpri8kPAGPVS0Cfpw7MpIoUzsiff8cNMcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kvpd+oIy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60A9D606A31D;
	Tue,  8 Dec 2026 15:32:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kvpd+oIy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BD081F0092B;
	Tue,  8 Dec 2026 15:32:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796743974;
	bh=s8TRyu1Un3D/LPnsILuHrRON+rq0m4lYEb+xU5xnDI4=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=kvpd+oIy4JemhfY+YzkrmkOjh9foaVur8D6kXK9v+t+7ztv10SRIk3B7myTEMjIwB
	 giDgDkLYW/LW0VeUO40EnUENVJ9Jit6eFmV7NmWTZ7Qv0nHOpKiVjUCCwBxpHsc72A
	 DWw5jiyUt1SROBJw2uD10V9YgX3d+kJLjaNbxvBv1QP6Kx4ccd5w3iUU9cLk/XTCtx
	 g8mup+YEOxIDKh93utKRkhtTpO8QxAp/0qb3n21awSj5S3xT3Zx0V9hDu1+jTp5v2s
	 UIgQan2cyqJqbXCRby1C/jlfhT6jBJnLw/0yRE1UVd+FDWiQeR+D1QnOyuz8mAkWCH
	 1bBd5sGcDADzw==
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
Subject: Re: [PATCH 2/2] ASoC: codecs: msm8916-wcd-digital: Use
 devm_clk_get_enabled()
From: Mark Brown <broonie@kernel.org>
To: phucduc.bui@gmail.com
Cc: Mark Brown <broonie@kernel.org>, Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Kees Cook <kees+treewide@kernel.org>, 
 Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>, 
 linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20261208111514.59108-3-phucduc.bui@gmail.com>
References: <20261208111514.59108-1-phucduc.bui@gmail.com>
 <20261208111514.59108-3-phucduc.bui@gmail.com>
Date: Tue, 08 Dec 2026 15:32:47 +0000
Message-Id: <179674396735.6344.15699340291425522161.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=616; i=broonie@kernel.org;
 h=from:subject:message-id; bh=ukOh+WD/6GVbeum5QeYJ1S5UYEsungnwuO0tO5ZlIeg=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIllBU2dPEu8ud/ELzT3u/WlMC5MTkq1fzf1h1aySZzS
 lX3SXNyRykLgxgXg6yYIktcFvfL+pLXa/gOLmyDmcPKBDKEgYtTACYinMzIcD02r7D3oyNb/xfP
 Iud1MxTDpqgbHPTLPL9lI7fQwnVneBn+e1XYiWT9/Bxi7lwXeqR6vsQOrZj2Vzvefk6zz7e9ZPO
 VFQA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> The clocks are only enabled once during probe and remain
> enabled until the device is removed. Use devm_clk_get_enabled()
> to simplify clock management and remove the remove callback.

>  
> -	priv->ahbclk = devm_clk_get(dev, "ahbix-clk");
> -	if (IS_ERR(priv->ahbclk)) {
> -		dev_err(dev, "failed to get ahbix clk\n");
> -		return PTR_ERR(priv->ahbclk);
> -	}
> +	priv->ahbclk = devm_clk_get_enabled(dev, "ahbix-clk");

Given that the clocks are only dealt with during probe we don't need to
store anything in the private data once we've converted to devm.

-- 
Mark Brown <broonie@kernel.org>
