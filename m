Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126794;
	b=j0ib/7dM5XSlb5m1kTFYaCGKcBAn6tA+ME/Nm6XkQ1sBPkl3p/DBx4hjzb09M5SiE7MM
	 AxrU2ZDOInG+45lHD8DkPs4OOxiP2yFfzIxjEsZCaZbo95rqfZHfueG2kJR2JlVmSnWo7
	 OXsxkjuJnuzG1P/2wC22gmliZjC7X75bZ2N0ZJXPm6hz1DmnlVxhjumpAOsCETEUB0npS
	 lpw4hdn98V7HsAoFnLi2zDtgyCTSc2xsP+89mNjw0gaPa0PGdUeeIQwJz6FTLowaswOY3
	 2w3ToT7dNIHWICvhILUePxT0Cj6eJ3F1MBiObI2y3AsvNJtPnxkUefpveUsMM1W1foA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126794;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=fUe0lTYsGPH7DfVU8Gcxiy68YIcpovAN5RVX7oIRaHg=;
	b=MFBrQYhraQw23wB3cGLUFDmdfLu5c7vTUefFoIQt1y09PLj+sF/cOA4uY8IuF4iW8AEc
	 L7rszrsmowMQmipHpofscqOrkYlRuSS8uTbH9et6+yjUXOzKjqWvkikk6XGk8t/XF3/wb
	 U65tjVeKvUzI1ANsiGyYYELSAZiGOlZfsCC65oCiv8ZIFT1Vwt1OTZq7LyBogRzjV0p/t
	 ermNdiES8pGb3L25anN55GrIbM79sWJ+QrwuFUNVmRBlkFuafFrBNSDpcAeT9MjPxz7PT
	 10vTSs1IcaP83wpgSmFlD+IP27ysKgLs6EDOUZwedfjqNtp1QUdVvbfdeuqwJeHgFCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jcb8kbiZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D42D606A31A;
	Tue,  1 Dec 2026 12:06:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jcb8kbiZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 010FE1F0089B;
	Tue,  1 Dec 2026 12:06:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796126794;
	bh=fUe0lTYsGPH7DfVU8Gcxiy68YIcpovAN5RVX7oIRaHg=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=jcb8kbiZvta9BS7CrhvLEZQb0HsTSRN4IiBNqhyeSJsthiTO6x8qo330islLquhLW
	 QcYtlyr9MBkF+yLFuzMXsvTvGeKHeG1sT5K8DabMY+OFvwXIbmyJWnta8uOCa4gAGJ
	 w8K7sq9NyRS1RKIpewD4f0gwQaE1RzSYLRsWooRcxEm85TLoxcudsVsgnYWi5BslWy
	 2p4L5rNFdzQVXSDWpQRNDrsOpxaE3iPKkQ46tsuzW9TbwMHxgwVejY3/HIh/32+i31
	 UXVry6HRKEAcKgeGjocs7ml6dTuqOYmQBoEkz47zsvEFsv+BvdeVkEwCNOXeHJwbzf
	 vu3ZASmfedb7A==
From: Mark Brown <broonie@kernel.org>
To: Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Andrei Simion <andrei.simion@microchip.com>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, phucduc.bui@gmail.com
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261120035939.12774-1-phucduc.bui@gmail.com>
References: <20261120035939.12774-1-phucduc.bui@gmail.com>
Subject: Re: [RFC PATCH 0/2] ASoC: atmel: mchp-spdifrx: Fix format handling
 and MR configuration
Message-Id: <179606358998.253439.8616587602123501309.b4-ty@b4>
Date: Mon, 30 Nov 2026 18:33:09 +0000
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
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1528; i=broonie@kernel.org;
 h=from:subject:message-id; bh=QX8+8ezqO/ZTuBv9LJUERWmNcSQYaG7SQ2T4/i+wNqA=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLL5drjNf9Zo+KFwzrKDUnOZNjX/2RHM8rfMleVj2awlf
 5hta48zdJSyMIhxMciKKbLEZXG/rC95vYbv4MI2mDmsTCBDGLg4BWAiVXcYGV6s4XR5Nyl+34UF
 LI8dNoVO2SndoKgVft337MasuHih5fMYGd5yVc4P+qng9Xf3h18/lzEvfGeyP6OXMcu5wrlZc9c
 sdg4A
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Fri, 20 Nov 2026 10:59:37 +0700, phucduc.bui@gmail.com wrote:
> ASoC: atmel: mchp-spdifrx: Fix format handling and MR configuration
> 
> From: bui duc phuc <phucduc.bui@gmail.com>
> 
> Hi all,
> 
> This series addresses two issues in the mchp-spdifrx driver: inconsistent
> handling of the 16-bit big-endian format and MR register updates
> in hw_params().
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/2] ASoC: atmel: mchp-spdifrx: Fix 16-bit big-endian format check
      https://git.kernel.org/broonie/sound/c/6d80a2e2b5cd
[2/2] ASoC: atmel: mchp-spdifrx: Preserve MR defaults in hw_params
      https://git.kernel.org/broonie/sound/c/bfa5f3714c0e

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent to Linus during
the next merge window (or sooner if it is a bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

Thanks,
Mark

