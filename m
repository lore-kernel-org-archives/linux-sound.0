Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797327378;
	b=cBjbzvkB6SL5tcGXNAMVcX9ZzZTmd0wzewYZR6kEJSUUhNOKv2DDGF4IH3w4s+Xiu4Ww
	 Aa3jV/Q/I8lyQq1F0oL0B7ccITuo+RvRpIVqZVHXh8mxQQMGtEHw8s+rB4AF53WSYH0Nb
	 RgFap0lDcrVdN4aQohTn6BDRLblNGVaBNpFQqH7nt6uDHN+VOOGIA849opiuEtdohlWt6
	 iC6+6Gl+R1LcQ2E2XoMWWoO9ag3euHOg4yw57gC+obfgIzCVNq3KjQFRAf5hmuNmvVEFV
	 /VIAsOBil3mBgJ5JsdZmFc3esnHQpb82AXNzR6t0Vo1CHyGz4+TZgattGWugHjlGZVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327378;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ZG53OuyPQzkLd8vgUJ9pbFTD65iBFo3ePPuZDE0spQg=;
	b=XwYxyvr5il78eIgvPcwvSJsFqreMfEmh0L52FObyhRnnQNOTXJSh6BJMA1qc6UI8LO1k
	 qIttZQ0eANWJWfmT0dYzjkBwbdaKYQyu4MZV7D4DquzGT5WZMrgVqs4PeOgjRIMQz3+io
	 M442bYSK7kFqCb1LeKKcduD5yHik+CQF4D6K79ItdKofCV91y7Hxz0Y8ckECJCyIcBCdH
	 o6aBJUAF3Qwtwm/I126EZVJxRuS2v+yXkptvCZ+YkUYf2aUrFWIXR7gxCKotryc1LVomd
	 BKGvMrvL5fo6QIQqTkDq444ZhR5YDLM5Ni1C2GL0pOH0Ems4nN75hrUMzAyGoU3PfnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mi5onuVv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D78C4606A31D;
	Tue, 15 Dec 2026 09:36:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mi5onuVv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1BB61F00936;
	Tue, 15 Dec 2026 09:36:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797327378;
	bh=ZG53OuyPQzkLd8vgUJ9pbFTD65iBFo3ePPuZDE0spQg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Mi5onuVvXtSXZkalDAAGtfy17LdNswU2BhpCU2dJhMZdHYM+vFS5z1/Pmt92edObR
	 aEylh6p3upLFARRVE2BJT4EDqroVoUwklpFMu0kNoovFttC3uRLFvVw6POWPWDoeK3
	 +ykZ3mMCvarrlFG4lb36D9N2wkIlJZkJQrKuLIAAZ1SI9RsiCX3IcW0V6TvUeYG1cm
	 wmctMpxzQ31BDVzk0sty6slNlLblozJVZtkHCyrerFtRzSTEctOFJMlJNAcOrvNhQA
	 7brdBJqIjOVWUjx06DBmdE3k2EFSyJsnCiM8BITDnA9VCuSA+S7xspgsW4npjt5NAd
	 A3fP5BvWD2//w==
Date: Tue, 15 Dec 2026 09:36:13 +0000
From: Lee Jones <lee@kernel.org>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	Bard Liao <yung-chuan.liao@linux.intel.com>,
	linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org,
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	Vinod Koul <vkoul@kernel.org>
Subject: Re: [PATCH v4 0/4] soundwire: qcom: Fix teardown, clock, IRQ mask,
 and broadcast races
Message-ID: <20261215093613.GS4353@kernel.org>
References: <20261127162402.3074271-1-lee@kernel.org>
 <3768f127-a07c-4c20-8a3b-ab47ffde68e8@kernel.org>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <3768f127-a07c-4c20-8a3b-ab47ffde68e8@kernel.org>

On Mon, 14 Dec 2026, Srinivas Kandagatla wrote:

> 
> 
> On 11/27/26 4:23 PM, Lee Jones wrote:
> > These issues were reported by Sashiko.
> > 
> > This v4 series contains the remaining four Qualcomm SoundWire fixes
> > from v3, rebased onto soundwire/next now that patches 01-06 have been
> > applied and multi-master support has landed.
> > 
> > v3 => v4:
> >  - Drop patches 01-06 which have been applied to soundwire/next.
> >  - Rebase the remaining four Qualcomm patches onto soundwire/next with multi-master and MMIO support.
> > 
> > Cc: Bard Liao <yung-chuan.liao@linux.intel.com>
> > Cc: linux-arm-msm@vger.kernel.org
> > Cc: linux-sound@vger.kernel.org
> > Cc: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
> > Cc: Srinivas Kandagatla <srini@kernel.org>
> > Cc: Vinod Koul <vkoul@kernel.org>
> > 
> 
> Thanks for the Patches Lee
> 
> Reviewed-by: Srinivas Kandagatla<srinivas.kandagatla@oss.qualcomm.com>
> Tested-by: Srinivas Kandagatla<srinivas.kandagatla@oss.qualcomm.com>

Thanks chaps.  Much appreciated.

-- 
Lee Jones
