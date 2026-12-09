Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902612;
	b=Wb/J1zh2YBnU6lR9TPpSY1I7lO+0a1mzYAinraRchzRwqo+qsDZx1gPN7CaHVx6Q+o5Z
	 gzz2X6PN1iFbCEayycfyJvR9QQzbApvTY68CgL+HN6ejCm0zpp0JLofWEc0+PfY2oCqE7
	 83xMCVAyMJ8QqBerssyA5IRWl93mwQvh+k/Q4X1i+Gm2yGeGCk6Nhi3SM+rwHVjAjPLS3
	 SLt1gNEyv0IzV0Y6KIuiOwXyLrWv1RFVb7Ys7gF4Qhe5dfDVfdcuT6+xRZNaZpGhMZcx5
	 m3sU8xSejDAWGqxNVOVXIn7IOY7aVkxBG7EZ1te89X55iwa+36bOuPfLNoy7ID2k+aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902612;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=NJnL0Fh4xc+nhR5R4lXQT3fVQ9ywwup4+jPAma+ttIk=;
	b=w6f+LVOjaaG6xUGt7VRBtgN9sW4b+YecDR8Efp2hX7gCiD12qbcxCe4+YVjMwX+xVjW1
	 qOLFJmrio89hjDec3G8lRkkh/J/e3DDfp3aP4+lmcIiRDB00E6RTW0yNK90JwkgSlc0KD
	 FKnBoLMe14q6wY2HXGwLyYa/IoZaAeZpvbomo8cnudFRKjmavG473pHngE2CSYYARb9/G
	 VKrqxLm7/Jk0dag+3nKXaOyuhwxRCNSyhZM1BlTXb7WUPmUJubfXvHkUSR9GfPDVUHwDH
	 BJef0nlRwtjhBV9TYPaDPJo9cd1lkB3yBFUvo4vV5UNUN9jyeM20gY9oibl/rtLFCjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ec8Xq+U9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A0D6606A33E
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 11:36:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ec8Xq+U9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 064FA1F0092B;
	Thu, 10 Dec 2026 11:36:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796902612;
	bh=NJnL0Fh4xc+nhR5R4lXQT3fVQ9ywwup4+jPAma+ttIk=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=ec8Xq+U9LdJRAS6su9Me0zrEEUvQ/m0k6zHHUqXhpE+REzS32U6bGQoodwDZPZm/N
	 C/2jwUCh1zMjuG2F41K/KPIeXd3XbjnC7dkVVFLWVSqT9emYFBrqZSCvocsB5ckmm+
	 p9+mzjTUtVx2NkSTi7KxcSyrWvcoH1j41f4hYL89gRkG8WSgp7bxlMiEEYdWmf8Rps
	 XVfyBhTbThPh8oydgbndTHUgMsoHKuYLGElLtJ55D+aFpLHjz8zNMaHvBVGwMX8qUn
	 tB5n0yQ+1l9va4eQGEA23yiu4j63AZQn82QU3gw+9aPuOfDFucgSb7p4svmR3//oeb
	 G6evf5vDEI8dw==
From: Mark Brown <broonie@kernel.org>
To: Shengjiu Wang <shengjiu.wang@gmail.com>, Xiubo Li <Xiubo.Lee@gmail.com>, 
 Fabio Estevam <festevam@gmail.com>, Nicolin Chen <nicoleotsuka@gmail.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Viorel Suman <viorel.suman@nxp.com>, 
 linux-sound@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 shengjiu.wang@oss.nxp.com
Cc: Shengjiu Wang <shengjiu.wang@nxp.com>
In-Reply-To: <20261203032545.2079364-1-shengjiu.wang@oss.nxp.com>
References: <20261203032545.2079364-1-shengjiu.wang@oss.nxp.com>
Subject: Re: [PATCH] ASoC: fsl_xcvr: Check the IRQ status read result
Message-Id: <179685728811.65207.2693188755266484650.b4-ty@b4>
Date: Wed, 09 Dec 2026 23:01:28 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1127; i=broonie@kernel.org;
 h=from:subject:message-id; bh=UeqQsMxbRB+gshC7TS2a0cV3zCn2s2S0os9QuVf3w4E=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKl+i609x3+9prj7ck9DnabN5avM45ayNhk2dUc5rnzi
 3zQmYv3O0pZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjCR7kBGhqbE6WwCS+VF3rzn
 vMVXduy8P8/7z5MjPsSXPOtVlnFWSQSquL+jKCBVqvHZtnyvNnvu68adCRr7IsuefBT6bnayYg4
 vAA==
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Thu, 03 Dec 2026 11:25:45 +0800, shengjiu.wang@oss.nxp.com wrote:
> ASoC: fsl_xcvr: Check the IRQ status read result

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: fsl_xcvr: Check the IRQ status read result
      https://git.kernel.org/broonie/sound/c/d09764425be4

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

