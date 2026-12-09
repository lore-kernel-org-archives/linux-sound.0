Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829470;
	b=fqq5S+AiGVDDDdcU4zMqnBDdo+ochjCuQEBkcwqZN9avtIYbjYnmp+tSAIs8QylbigPn
	 ZafPBZH1Y09Eh3Hr8CiDsd+SdDQuW4TYUtt5pn0H9XXMl6CG2KN0noEtkdwqOwotuYt7x
	 b9pakZmA5fQok9vc4SZkEpz9nap791GnfascTwFwG5WyJIVkBoBV4AnRKsQ5tOPQOL+Nn
	 3oxPyJCBIHvIEYC5VsK1CXe1+Tp+5BUI8no6unmRhcCMnH0Ba1zT8PrU5e5JcXmCRz8hz
	 WSQ6kMif6o2O8xz2Ky1kgvDBv6R9zxwwt0Js9oW4/clK5JKG9L9vA6a2le1reimnzzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829470;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=zVTY2Qk+q9fwbrW5XdyOj7OSxOGFlylTxN2osY6HERs=;
	b=vTHtyEqShiaWgK2uM3oKcBhWDfcxK0BZvgdcJyrhj8HqaKysiO2GJYVdN4kPCEf8LN9z
	 am3azKna8fL3OzUmLGyyFaON8gBvSqQhOOvCIXN7vk3WoM5ilGNQgS9hR8/03ziP3lfUt
	 TtCY5FvfKW3ohLkLKQJqZVMTK6rznB/q3BrPc9pndtoOP10zxBNe+ZW11MdP8o2xb82jS
	 94EsNYlpX1XOijEzXcyaP4MB8wCIG/tceC7CLTa66VR4tJQ0dCgeRCOJVRwOiPDU0j8HZ
	 Qfzct6D4GF16O6ghpFkxxNyc9dJbMVxdseNV/obIK7rH7ZX71rvXWIogsXKQRtxRd3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="V754w/ZF";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97D7B606A330
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 15:17:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V754w/ZF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBB041F00A04;
	Wed,  9 Dec 2026 15:17:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796829470;
	bh=zVTY2Qk+q9fwbrW5XdyOj7OSxOGFlylTxN2osY6HERs=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=V754w/ZFdp5awZjKSVdDv9aFMsgRIcCY1MUZEHTwGXSGUHkD5QeOm1zJgUpSIKLh4
	 2bDt0U+vZ8uGmNW9sg6EOwcI8Cap7kqkj/6VJdhbpKNoyvPO2Mt1ubXCwdczQAv8pj
	 fbbXvwPPEssL9m/yOUYNQ/EBduv2qQVe7KvFPLdRKgZLc3nyZZxcDXrdmFlxVt6w3O
	 wx+tiPEYISg2M0+b7VzN/+YvkhIocjqS2zFFjl15Ccr5aFgrrtta4ksCUI4/cEGtOz
	 KeRF8aw03GzQhfWZDEuFVDhPy+mIWUXz/bn0kz1MeRAWg1Ugvm3PE2AlqviKlYJRYy
	 3zKGPYA6gTAEw==
From: Mark Brown <broonie@kernel.org>
To: lgirdwood@gmail.com, shengjiu.wang@oss.nxp.com
Cc: perex@perex.cz, tiwai@suse.com, kuninori.morimoto.gx@renesas.com, 
 linux-sound@vger.kernel.org, Shengjiu Wang <shengjiu.wang@nxp.com>
In-Reply-To: <20261209095751.2459995-1-shengjiu.wang@oss.nxp.com>
References: <20261209095751.2459995-1-shengjiu.wang@oss.nxp.com>
Subject: Re: [PATCH 0/2] ASoC: soc-core: Fix DAI phandle reference leaks
Message-Id: <179682562519.65207.12033790599741951005.b4-ty@b4>
Date: Wed, 09 Dec 2026 14:13:45 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1626; i=broonie@kernel.org;
 h=from:subject:message-id; bh=9RPYYvsVnW37oC1X0sotbAbGIcWiVfErNNEWU/GWh9g=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIlC6UDjj0OvPgqd2FX98QnmXO4av5sW3U2vCpbZfV24
 3dbPygGdZSyMIhxMciKKbLEZXG/rC95vYbv4MI2mDmsTCBDGLg4BWAiDBcZ/te9chTZlGnxuvLW
 3QUcPsVrHlSum3Twp8b+SRE5Cp2zyiYz/E/w2VPrt+7w1mc9wYHbKyxW3Py/wOLdLtap8tnHhJN
 Vr7ICAA==
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Wed, 09 Dec 2026 17:57:49 +0800, shengjiu.wang@oss.nxp.com wrote:
> ASoC: soc-core: Fix DAI phandle reference leaks
> 
> From: Shengjiu Wang <shengjiu.wang@nxp.com>
> 
> Resolving a sound-dai phandle takes a device-tree node reference.
> Release it when DAI lookup fails after parsing the phandle and when a
> successful name-only lookup discards the temporary link component.
> Successful link lookups still retain the reference for link cleanup.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/2] ASoC: soc-core: Drop the phandle reference if DAI lookup fails
      https://git.kernel.org/broonie/sound/c/bfe629c8a08c
[2/2] ASoC: soc-core: Release the phandle reference after DAI name lookup
      https://git.kernel.org/broonie/sound/c/553a23f9b02e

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

