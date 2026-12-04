Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648141;
	b=W6So3ekJej7gFdSHltnDxQwEOiNC1dCrp9yY8kGTtj2KONhULTEw7QisHccvrtgz5Nxt
	 EVqcXSOMSC9QNL/Mw0YTPTZnAU67zz6H8s4C4QXJVv8oFin1NlK4reIuuxeqm6Ig72qLM
	 AqIj+wBjFBemmln91jUmlGxHZFarngio576RFoKL4Am5KykKPe1xChQ3fFkCCfB669iqh
	 2FPnKxaW3tRQwJs8SfL8kw/K4oB9H+dm/RS8ZRDEAS16gGi+eOIr8WnoVPdadHqHZf68n
	 QpiJ+y0AR0R3xRDH85VqvOUcf+Z5pYltCJe46GoGUchXZ2+TLRr+86tGaBoxRcxYX7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648141;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=06jD7j6Ocr/5ujhXbba43wcuq4x127k9CoSCXQh6fLA=;
	b=cBZaeYJhfJf8+BfS6VdTMCLMmcBisnAhYHaPRZ5naF6SwlYQoXHufXO+KwafNF7N8YTY
	 E8n87+tKbyF4FZ0aPsUHmWOFzhPG2JAoTF1i0O2cVyK7MmWha1HGSf+/S2poEk9L4VnWd
	 Cz+J2qZqjBjaqt5uOVzQhMnUUWya7lLBxJvkjWVcEDc1bbNDpBPjw+Vi2xnE4xfoaI95E
	 MqFG+97vXGjClP5TVtKkWLMusmbAr5Dzhn5mEl0ZVegBuvPECcfnuBN+c1s4rlA7yb79z
	 Yo/j6+9+R7g0IpT5CGMv/5HxdvyEI6aEMroLrXSQPjt8HVdYWHlIvJ3KrQtZGY/WvFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J9VCPNPg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58773606A333
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 12:55:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J9VCPNPg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30C911F0093B;
	Mon,  7 Dec 2026 12:55:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648141;
	bh=06jD7j6Ocr/5ujhXbba43wcuq4x127k9CoSCXQh6fLA=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=J9VCPNPg0qkjdI0SVv/CeHZUy2DjMT+k4XqnjldsD2LwgSjJkt0rAjs/yUf8m4oPE
	 etX0FetQJOoqBwpvuzDWI8mWb7rLyyYAgX51i5DV4fB3R1ts1UaibbB63keHDlR4pp
	 zpyi0dgomj3tksmFie9sk8S7VCEqZ/gEuBaUmzgRcNWGWj4RmOUY7SUFQ6jfOyrPYb
	 PL8yaSxcAgEuP5tPAoPFxUItVk6fQd6zl+uIz2JtLUSuYj9wIT23+KEjW7x98DPXP0
	 WwpmOCShXNgKo7jwOCqV5R2yWRu0aad/6w1TGz9SuzcYRi/Vf9BxBbNYBS/wngXRxX
	 cvUAdQAUMiRRA==
From: Mark Brown <broonie@kernel.org>
To: Vijendar.Mukunda@amd.com, venkataprasad.potturu@amd.com, 
 lgirdwood@gmail.com, perex@perex.cz, tiwai@suse.com, superm1@kernel.org, 
 fanwu01@zju.edu.cn, simont@opensource.cirrus.com, kees+treewide@kernel.org, 
 Haoxiang Li <haoxiang_li2024@163.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261201150253.3509574-1-haoxiang_li2024@163.com>
References: <20261201150253.3509574-1-haoxiang_li2024@163.com>
Subject: Re: [PATCH] ASoC: amd: ps: Release child devices if machine
 registration fails
Message-Id: <179640542152.164407.6351110065452854398.b4-ty@b4>
Date: Fri, 04 Dec 2026 17:30:21 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1149; i=broonie@kernel.org;
 h=from:subject:message-id; bh=xBAre3MTnre27MEXmqpYQm4Kb1+mr/9Xqifvwy43vng=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLF1pz8qexa83itbEbr5t3fF6p2adyqE245MXn7wefZK
 sGCzjKMHaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZhIgDDDf+fW0p8ic8Jrbq0x
 +73mUYu47hShtIpHVeufGzsWZ9u8OM7wv1qP4XjalSdFB2Prsk5L/Jx3vqJqRWbG8Rv8t/0vz3T
 8ygMA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Tue, 01 Dec 2026 23:02:53 +0800, Haoxiang Li wrote:
> ASoC: amd: ps: Release child devices if machine registration fails

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: amd: ps: Release child devices if machine registration fails
      https://git.kernel.org/broonie/sound/c/f1ee452b9dec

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

