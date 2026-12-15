Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324652;
	b=Wylmv2/i8IkHB4O4P2aQzGyz/tQ52OgrcUdTAtKgsUgtw83q/uIDKRqQm/pGTJQINpHe
	 WKNHp/3b2URsXd8pAoeq6tm0F8wqdAwHOg6rPI+FL1yOnuugnmArulWfM0ywzve/KO7nw
	 DYnDvp9Q2MK7J/6nX4Ey6G7lYdqRD1BeifDmZtF6CEfKap2u3MSpKw0KY4ydqRVvu+O8q
	 QxRYgFXNbz15uzAna1zomYBMfofgxTgr18x2rnr0etQCpInQHYkRcsPDUwPFvCP4neYjm
	 zQbaRuGzqDPAWVAudcnuCsvYj1w9FAQNEfkYONsNVUIQ//zJoXbu6sjAPBubl7bGLqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324652;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=ETyxEGANaqJcShPs0zRLMjVkM4uEwhpF+IVK4dlKTa0=;
	b=PDTXAPOweup9qvCjQif5i8l18Zr5hLjgp9TGnqSoHPqC2BY7rpH1GsmRjeYM3gPH+0LK
	 I7pTaS+wPZvJhl2si/u18UE7b8WrpbqXMgFrpHmdLSdX7/gDOKe+Vx2J67ek8cSeRa6Qq
	 o4pCRsDliiyZp649pFRpZuqzL1C2jtZTBjermoBf6bR8XoFox/OBc32wYL/UmZ6qb3C30
	 98IsgrGkTtI+vLFpvdrIKegnme3rgfyXQ62wxxKL0VaCX0S/sc8YuYMHWcoviYfTer0bN
	 TzQO1JyKMC+Lc5I5/AEnZZ0qgcqQ3nXhtkJNkz6nGRxW4tTQGBr+yaU7Bqqpgfe6N5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IRRVfS2V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9396E606A32F;
	Tue, 15 Dec 2026 08:50:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IRRVfS2V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E04751F01564;
	Tue, 15 Dec 2026 08:50:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797324652;
	bh=ETyxEGANaqJcShPs0zRLMjVkM4uEwhpF+IVK4dlKTa0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=IRRVfS2VhvDIiKPjWqrZFIpQze9qQochp4Fm+jAGwsNn8PFXtO/CgVWmYabNOlJDX
	 9SZXT2CzHnbzrOugBvBs+4tsQJBFgWjwCwqfQ5wg/5jEkWAiYlzK6LV2nkJ1X/P+Qi
	 k4d9FUiFvRB65FheMu2Tz5F4e/OeXKm7D2/1q3F5seZiODVD1EYN4HdL6QhTpcEJLF
	 lekRg6k9TlZ/F6FfRZDb7Y3667jciTi1kNmfEcQ/9J6CfeY/VybsCcqI33Fes2AWZg
	 ja5c8/9l+HjWTIHXcyo3sDgmGmx81goHUvyI1ZwJW670SRygMi59BoW/fts2W08yhL
	 D7JVwlT0B7/+g==
From: Vinod Koul <vkoul@kernel.org>
To: linux-sound@vger.kernel.org, 
 Bard Liao <yung-chuan.liao@linux.intel.com>
Cc: vinod.koul@linaro.org, linux-kernel@vger.kernel.org, 
 pierre-louis.bossart@linux.dev, peter.ujfalusi@linux.intel.com, 
 bard.liao@intel.com
In-Reply-To: <20261210055627.3908502-1-yung-chuan.liao@linux.intel.com>
References: <20261210055627.3908502-1-yung-chuan.liao@linux.intel.com>
Subject: Re: [PATCH] soundwire: dmi-quirks: Add remap quirk for HP OMEN 16
 board 8A4D
Message-Id: <179732464946.204293.16494462643342792158.b4-ty@kernel.org>
Date: Tue, 15 Dec 2026 14:20:49 +0530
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
X-Mailer: b4 0.14.3


On Thu, 10 Dec 2026 13:56:27 +0800, Bard Liao wrote:
> The HP OMEN Gaming Laptop 16-k0001sa (board 8A4D) has the same incorrect
> ACPI description as the HP Omen 16-k0005TX: the BIOS declares a rt711
> on link0 and link1, while the hardware actually has a rt711-sdca on
> link0 and a rt1316 on link3.
> 
> The existing hp_omen_16 remap matches on DMI product name "OMEN by HP
> Gaming Laptop 16", but this model reports "OMEN by HP Gaming Laptop",
> so the remap is not applied and neither codec is bound to an ACPI node.
> 
> [...]

Applied, thanks!

[1/1] soundwire: dmi-quirks: Add remap quirk for HP OMEN 16 board 8A4D
      commit: ecf6182f815ea328d89d31a0c918b0f0165bf6f5

Best regards,
-- 
~Vinod


