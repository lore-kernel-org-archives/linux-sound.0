Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324646;
	b=yweebOUj9Za3ITYXdI/M0wV9RgceTsVDN3ulGoycT47WBnBxMEkihDCgVirJRRQHcFPX
	 RDF7S1LrOmpoiNPb/UrH8j8iG/abqGuHv+rE8aGvrGox6Jl2Pa/l44aZqspx6grQjwyU1
	 m/nl7ZSIxhhppiVTZOY9nRq1HLFDUlUQNXd7MvzglUJAyMLxX36RIdcuozJXkpMxeCAtt
	 ERe3aPIozVOUEXLqfQCWXO6AJWFr7CsVzWalq7e42PtPS9w1nwvsftYE+iHDLQQExoVkt
	 7bPYTzRceNjtmTjnAhC3/mm3oNnw1h3AdiXF1M7kndWjcPjHJciUlQ+B3fSqZdh2acg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324646;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=OHlmHsQyZZP+cOt1qLiOfBnXvPlQ3QOXJOxsJVmGBYA=;
	b=TgJJ60z+t91+djVNJj9nkG4rqEfda0CLcyojdsALJAHc8Y8pAPefbFTxIotKxEFcdvQc
	 echUambHGXTdVRoD/7S003GEc06jZCyGwRvySKPhK9OhLiDr64y/REJw+d9JGrtcBPAso
	 XzU+CQFUiRlFv+Qdkmd1mLuH99eAhAICOvx+NP4zHijOb0jqhiYLCmQgHH1i4hL1jnEq4
	 38Tf8rTB/Il//BUmaYlo9EBDEgmRcqL+prcX7JxwJMKA6DphizF2ChLsuANEqfJib/27I
	 5UvsrdEpgxhFPxjusDnLJHLQ8twGsYjXyq30/XJ6kAktkOZIljIVjtLP5DGUudmHVgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AD7dJnSR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C753606A31D;
	Tue, 15 Dec 2026 08:50:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AD7dJnSR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8A231F01566;
	Tue, 15 Dec 2026 08:50:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797324646;
	bh=OHlmHsQyZZP+cOt1qLiOfBnXvPlQ3QOXJOxsJVmGBYA=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=AD7dJnSR8aVuf6n3Wz7cieO3UuRFzvF1gLDKA7BMRcRmubtMDhtFwU+dqHMLtzRam
	 o7YFMyA7JMAaSm0L+kGtEDCB8tPXxezTXIpb3gkGjrbsnEESrGB4zvaO/uqw0JSaE2
	 99ypzlIf+w7c9E+Fjw/e3I6ZK604ENgW4+s1BDBcPSybjeYa9a1RuzJHFq+ZaISuSq
	 XMu83hXAefirkAcYSUsbhpFCeWjRJi7brrGCNAgDic0oTB2l2Wd1JyOYTFYtn9gHHg
	 ph5cWSParwl0478AOCWitY07O5R+iumJP0shfvuJu82TvNjvju5RLMb2uIx9IilgwW
	 ir7ThfSfyKs7w==
From: Vinod Koul <vkoul@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, 
 Bard Liao <yung-chuan.liao@linux.intel.com>, linux-arm-msm@vger.kernel.org, 
 linux-sound@vger.kernel.org, 
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, 
 Srinivas Kandagatla <srini@kernel.org>
In-Reply-To: <20261127162402.3074271-1-lee@kernel.org>
References: <20261127162402.3074271-1-lee@kernel.org>
Subject: Re: [PATCH v4 0/4] soundwire: qcom: Fix teardown, clock, IRQ mask,
 and broadcast races
Message-Id: <179732464350.204293.1669124790197462343.b4-ty@kernel.org>
Date: Tue, 15 Dec 2026 14:20:43 +0530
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


On Fri, 27 Nov 2026 16:23:40 +0000, Lee Jones wrote:
> These issues were reported by Sashiko.
> 
> This v4 series contains the remaining four Qualcomm SoundWire fixes
> from v3, rebased onto soundwire/next now that patches 01-06 have been
> applied and multi-master support has landed.
> 
> v3 => v4:
>  - Drop patches 01-06 which have been applied to soundwire/next.
>  - Rebase the remaining four Qualcomm patches onto soundwire/next with multi-master and MMIO support.
> 
> [...]

Applied, thanks!

[1/4] soundwire: qcom: Disable runtime PM and avoid clock underflow in qcom_swrm_remove()
      commit: 666034b20ec22b247fe838ad145e8e4503225673
[2/4] soundwire: qcom: Check clk_prepare_enable() return value
      commit: 3a872d6a6e6c1b12954238eafbb77f6ed1be479c
[3/4] soundwire: qcom: Serialise ctrl->intr_mask updates
      commit: 145d6af786606431ac7cd56decfe216e7845f775
[4/4] soundwire: qcom: Prevent stale broadcast IRQ from completing subsequent command
      commit: 2fcec22ffc5c2dbc8e9f0bef465c31d33f54ee70

Best regards,
-- 
~Vinod


