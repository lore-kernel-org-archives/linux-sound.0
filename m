Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324649;
	b=3UDBbbINRQV2cL9qmRVKAu2FqYIS6+q5CF/YjleThVwCSUHS0L0z2eeHkp/X3nXr3c3t
	 mzFybZ/7/R0UPkBlU4CkNpM48qn6j/Ren63HG8+ChvS/1YjZ5wfQ0uFiFSLyjA9QnnPYF
	 wlY/GgrYUg2GB3gSCqhzctKltnNs3I+Uro62BU2sxfr/PUnxUvHTs9saDPZDfVVLHxPwm
	 oZVqiyBd5//CPmT0cTQcBi9YplEEe8S7x4SYTz5RXJikzfJV55TP+cJNie7U1iNOGlaSF
	 NS1Obs+PLfV8IUKeqA9YN+0ZA0412iV8vEtxWYWYk2c58UFCJ2gkrYIpSDv72J4mzTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324649;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=iP5AjcokK0BU+Pd5zseHvxLrGK5eSc8uxvPeE6kpX5w=;
	b=2mb9J14Afatja3qws05H5ZlHQyPmXHYGKUiNboka0o5nG/9jBNe44ig67IS+41uj4CmA
	 h2ixxLBQX1BJZzhBVHTgLDmLvHfUydX9ePWW8Cs+LDg+xbjWmySaj7dTXjvTuzTB2macJ
	 bv0MMv12jDZPjUDqnf6MaWF18Kn/3WPocou/eWIxi+ppdnSpX/s/BSYeVwE0hQoyv2buj
	 7qJ/agLw8eQHpwG9861DMnjiE25KK9wPsVZZcULQNxueLeGMYMiZ+sweKe1ZxsWCkZUlH
	 72d1MpMereMiWIglewmu/G87/XJlHEaeGzOZSuODxC8em+3SbBr30/f55hVoxufWiNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WUhPwCd7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADF64606A329;
	Tue, 15 Dec 2026 08:50:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WUhPwCd7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E72551F01565;
	Tue, 15 Dec 2026 08:50:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797324649;
	bh=iP5AjcokK0BU+Pd5zseHvxLrGK5eSc8uxvPeE6kpX5w=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=WUhPwCd7u6i0j7iKv4I6rjvNBv7RN2tQOEQMKs9RpYDaBUe+dgmSzrq1+ycNlOoUO
	 TJjXjqGZOPp9IEVfDEHFWU3ky7pvefqUiBWgsJVPHmtcKddtJPCtTVANIBzxKnx4yV
	 iHbdymVtgGGsHWkfiZLLz4asyeSnDQ/c2q+rvsy0WtKJNqKrvOud5zov0dzcrFIQVO
	 XyBON/9I1VTAzj7VRY/k+Np7T24wXrIFf+cPK7nyzPWKX8Zy0ZWMdLi/Mk14lIEV9q
	 T1Wxq0P9iBahgAVTXCdHvO22gJnKuLNBaLju7TMZOQd8ZCMtQBL1ORhYXPomR7noHr
	 hMb3Cu0Sj9Vjw==
From: Vinod Koul <vkoul@kernel.org>
To: linux-sound@vger.kernel.org, 
 Bard Liao <yung-chuan.liao@linux.intel.com>
Cc: vinod.koul@linaro.org, linux-kernel@vger.kernel.org, 
 pierre-louis.bossart@linux.dev, peter.ujfalusi@linux.intel.com, 
 bard.liao@intel.com
In-Reply-To: <20261214134944.166619-1-yung-chuan.liao@linux.intel.com>
References: <20261214134944.166619-1-yung-chuan.liao@linux.intel.com>
Subject: Re: [PATCH v3 RESEND 0/5] soundwire: Fix bandwidth leak in
 multi-link aggregation failure
Message-Id: <179732464649.204293.3952052393975545683.b4-ty@kernel.org>
Date: Tue, 15 Dec 2026 14:20:46 +0530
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


On Mon, 14 Dec 2026 21:49:39 +0800, Bard Liao wrote:
> The existing code only copies the params from the first link to the
> bus params, but it doesn't copy the bandwidth from the other links.
> This can lead to a bandwidth leak when multi-link aggregation fails.
> Fix this by saving a snapshot of each bus's parameters before making
> any modifications.
> 
> Tested-by: HyeongJun An <sammiee5311@gmail.com>
> 
> [...]

Applied, thanks!

[1/5] soundwire: move lane bandwidth into bus params
      commit: e507033871f0e539af119cb27b2b11e7cbebffad
[2/5] soundwire: Pass prepare context to parameter computation
      commit: 3735b39785b764ef41c5e100134efd09e35432cb
[3/5] soundwire: Select the correct runtime for lane allocation
      commit: 0a343a8e743b9b45a6626ddfae89b40b3ba3e196
[4/5] soundwire: Include the current stream when preparing again
      commit: 489e0dc3e67e39911a0e6d76a36956994315f955
[5/5] soundwire: stream: Fix bandwidth leak in multi-link aggregation failure
      commit: b1bc9c28f064607d50575d9995eb8d9bcd99ea06

Best regards,
-- 
~Vinod


