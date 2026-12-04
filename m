Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646867;
	b=4P1Y+EmbZLzakrfZXch/eaRWfxsRGuGM6ExcAVbofXzg6IoWcJuLl59JLjQWNyNzO66j
	 l9ND19uUeea28/L/4TO1TJ4hDd5ae4Gax5eSAKkxp2sRT6IYI55A1Ng5nNjjCE0Vw41HT
	 j3dCS294CKVaa5x2qKw6LYfTWBiD5DmA/cT0Cvpeo/CW7IMMVEefF0cUZl505/FzO3Zk4
	 qpAq+eB+6yZn/yh9RRuP7DpBwG6fljiwTE7r1Zt1g65O/CEgkFcpTwJqYZAs5FQtyTcVE
	 Dv3FwuYFqwA3PpfUNvPejBEBQPM0/bF5BUPLLYQNPQJIzt8Cv9iFjK0C+7ncYW0PdTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646867;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=we0k4SZZsqFCzX3R+Sl9kIfb75HZnO4oDOWyZQbYsKM=;
	b=PVWlJAo8K3CBFefsMwZdEtliq+kM4qi7oDQrgtAXCiisQb0DwJc95w8Bz8Yw3Xw/9us7
	 TGdYELCg0llVo2g0/3kBBVI0WfBskGuwy6pRfADA7C0dT5xA/QWVyl6XlQ4gpeA2rJVEi
	 oeDde7YeTdDxHxOfnkxolaTs8Vm39FixB4x+3dK6dpzDDtd+wbfm/vj8ju4G6zUz2167h
	 WgNNfXOQIy+/VmPSd7qJLXITe8TzSe6L0Z/0sYZBfiV0oJVnFW9u67mKIWaM0XAlmmNDi
	 8FrWxiAk83I9qDn6Q6g2uriCZniC+tej051QKEg9ogiJJOe4smhWnGhWiZeGEND4X2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lo0ifSO0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DABA0606A324
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 12:34:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lo0ifSO0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 550AF1F00A07;
	Mon,  7 Dec 2026 12:34:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796646867;
	bh=we0k4SZZsqFCzX3R+Sl9kIfb75HZnO4oDOWyZQbYsKM=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=lo0ifSO0EVmJtJi/gAOc+JFYtk4ouqTx1qXyyVqf4XF3oVdUmV/U+TOjPCBwKD3ph
	 roKm5nwiwVtQjU2eITjnGyi1V+OBoB0DbMZFvyTy1vxtwMEa/MKgG/tvJbgs+jY9vc
	 0zqvy3DxZDc56BrrPoN26QyNHb9RCKjOXI9lz8IM8SqdaBu24bdJanEUBMyZWfporL
	 aP9LeEG8iAm64TmHsEgwzVgUl6qJcYGg16OXHKIqvfAJyHSVNPxk51hAZiC/tK1zSQ
	 h0h0PeKi8ep4eNn5eaFZFN6/85wQTXDC1QZ3gFQnBWmbrfFuWvPWl3zsfS1nhdseMQ
	 gAbdMb4ulvVJQ==
From: Mark Brown <broonie@kernel.org>
To: tiwai@suse.de, Bard Liao <yung-chuan.liao@linux.intel.com>
Cc: linux-sound@vger.kernel.org, bard.liao@intel.com, 
 peter.ujfalusi@linux.intel.com, ckeepax@opensource.cirrus.com
In-Reply-To: <20261204143720.3631183-1-yung-chuan.liao@linux.intel.com>
References: <20261204143720.3631183-1-yung-chuan.liao@linux.intel.com>
Subject: Re: [PATCH] ASoC: Intel: soc-acpi-intel-arl-match: use dummy
 topology for cs42l43 + cs35l56
Message-Id: <179640216257.164407.18156082845161173646.b4-ty@b4>
Date: Fri, 04 Dec 2026 16:36:02 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1173; i=broonie@kernel.org;
 h=from:subject:message-id; bh=UovyFoYYlFL8h26Fz2QKQIBjMnSlAN0iDiiFWXVvV1I=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLFll+4f8Frhr/b6ZzNPR/9t77iNXedZfVzW5ljKvPCb
 1Zz6xUtOkpZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjCRVH6Gf1b1fWmnnn9zrS4O
 Zrn8TzH+V7bTykNRkSytp778OjV9YzTDX+lCCck9fF3OzpuPRb56Odu0fZ6XyuTeRn+3lrKkDNY
 UDgA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Fri, 04 Dec 2026 22:37:19 +0800, Bard Liao wrote:
> ASoC: Intel: soc-acpi-intel-arl-match: use dummy topology for cs42l43 + cs35l56

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: Intel: soc-acpi-intel-arl-match: use dummy topology for cs42l43 + cs35l56
      https://git.kernel.org/broonie/sound/c/d98db26e5bba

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

