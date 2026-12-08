Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743275;
	b=oeZlIt6RybR4dSynRdBgY3PgU2uBSR/N91z/bNgzhGHL6QbEo13BnSZKvyUzKz9b73XL
	 8NeRZQtISiQn9UBhuf5uhKYSQIN3ndJ/HhgKOZott41C43yLdL0/zg+Pd7+U+Soue+P5A
	 P1hxEN+8W1hU6zpSn+3GCVxT0T0Hna8E5wzuGMoLujchM1tuoMK5AeyQhArM/aODo9ErN
	 K0Eu8ZMYQTF2d5+WYhNAabm7JLqRJrLmYjljA5gnmraL6gK64cd0tePl85mINmpgjjPee
	 QB8ky/gCB/Ke/0YYU3TEBd8xKzHrR6ZBaLwwk63yqJ2UlcT6/AJ/u5GDzzlZspyyW5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743275;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=xjVRLsCcdAM4i85rQrMeFeWHQfdmEhnBeGxHMu29RmY=;
	b=U0dhZ9fzptneMASyEZmNm6J6oOdzc/BhlIUpiKV8txSXKVgofnC6Cn/TxXq5J7uJqG1B
	 xKBzH0rkca3nBRWt7raVKrVJH/xvgKChU+lOu3gQ56qg36YC5H5omNthnN5cTE5xHODmo
	 IQWmbkGfJ9ehLO0CTEyosy0TneXHjagvz/gHeeBwrf8GTjQCi6icP6arzdL9JdHw5EYrb
	 q0E/2HwzxVmGVvYNll/XEW5G8KiNXpkefpQnP3wX1EpDybwyYoxbz+QO2q5citZqD/ND1
	 NqYQrMqnaz5Q9tUvBsxY1wCvluSKthDBqSfsPCuBu6kBZuBrEakgYhnSEcZUF45Amrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aVuZ1x8H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F546606A31D;
	Tue,  8 Dec 2026 15:21:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aVuZ1x8H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 942B21F0092B;
	Tue,  8 Dec 2026 15:21:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796743275;
	bh=xjVRLsCcdAM4i85rQrMeFeWHQfdmEhnBeGxHMu29RmY=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=aVuZ1x8H5j7Vkj3Ej0dgUBi+TMscY5RmrkypuQpCRPucWpOgYh0sxR/QwscQlzkJM
	 7tDzZ2tWvPCxTM/T0ETA3xNpHgRlZ/ZJqyIOhOcFQLv2Q7F9vn8ANxjscjpq0qPXSN
	 WGXmH03ro/I8Fj4mTOlrvgQ+EXQmWE3KCDfjTV+PnNMqvNVFsvQaqujVmcMSvlcYfy
	 OsnlSJrJoQj3mwG322wJKiGgnvtf5Oz7i28GlFpoMNZa+/Nm3203bjq/4Fzxf58D5t
	 egmdixISxxU3HlaYkmiZ7JFxtVk5M6uu6Nanb0CrhzU19QOYI8D32CnQ+BPmH99hZ1
	 w9iYYgilMrLtQ==
From: Mark Brown <broonie@kernel.org>
To: linux-sound@vger.kernel.org, Niranjan H Y <niranjan.hy@ti.com>
Cc: linux-kernel@vger.kernel.org, ckeepax@opensource.cirrus.com, 
 lgirdwood@gmail.com, perex@perex.cz, tiwai@suse.com, 
 cezary.rojewski@intel.com, peter.ujfalusi@linux.intel.com, 
 yung-chuan.liao@linux.intel.com, kai.vehmanen@linux.intel.com, 
 pierre-louis.bossart@linux.dev, baojun.xu@ti.com, shenghao-ding@ti.com, 
 sandeepk@ti.com, v-hampiholi@ti.com
In-Reply-To: <20261207040158.1514-1-niranjan.hy@ti.com>
References: <20261207040158.1514-1-niranjan.hy@ti.com>
Subject: Re: [PATCH v1] ASoC: tac5xx2-sdw: add missing 2-byte registers to
 tac_sdca_mbq_size()
Message-Id: <179673330116.6344.9420720861193110976.b4-ty@b4>
Date: Tue, 08 Dec 2026 12:35:01 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1158; i=broonie@kernel.org;
 h=from:subject:message-id; bh=DmgnRYQjHVP2mNWqUxjurIJDODCPzNT0FW4LJK8u2JA=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIlFNI8L/Uumyq+V13Q/a6VZaXx28s+NmmLOHhrLB+1p
 V5Y6Ta5o5SFQYyLQVZMkSUui/tlfcnrNXwHF7bBzGFlAhnCwMUpABMRUmb4X1zwiidr8qtbXe0H
 I+Vncr/am//xjFrDxwPMFx/t4T+ebc/wV3DLpdMGCqbGu5bxytz0SDqpf3f2nS2OblJsxySf5i5
 4wAsA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Mon, 07 Dec 2026 13:01:58 +0900, Niranjan H Y wrote:
> ASoC: tac5xx2-sdw: add missing 2-byte registers to tac_sdca_mbq_size()

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: tac5xx2-sdw: add missing 2-byte registers to tac_sdca_mbq_size()
      https://git.kernel.org/broonie/sound/c/4cff16d8a1af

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

