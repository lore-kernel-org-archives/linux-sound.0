Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324635;
	b=cxuB4FXyAsPh0SJ5HgNQzq9jKcUEFPeM21al0YTo5q4MkC7hnoGRMRYiFj+b1d7C5Cd2
	 FXwMzI4dq59jAmSlpGhyPC0VQhZ+CfNJB4DaXtZzh89sYfYIaPfK1Z+Lgs8eiffCVzbIz
	 PYtz0qFGnYAAHO2QWLVEsk8veXPe5gPelWt2NrQshwhhD/FUUYkJcYQ9ZLoTrsiegFWw0
	 qbKM1LCo5iXMeoIAG+u+kMI41jjmu/N3FtWVm1M41ZmX4bmEBCuolV5ayW0BUs9CAvEMP
	 5Qd9GOKtgOn7TpJx1O3ombfTPpMXiPpke9QnEn9Kfm2rAgiqgH6IA/gTkXAJWBMMcJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324635;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=aRGRIcTQ36YQNgFtShXQevdaZED6T5ZH29zfyHn8Jvs=;
	b=BI0UjCHA1srUz1T00uwYwgmW11yR5Jy2PeTZcN3yBP3rMjSe57X6O8/ApFmHDkuiUhik
	 LywVAJBOcJS6iGNy1YWqLx9e2Vb5XGKZ6m42Dh3EBpbQmpU2bPTofDmXkBUxE0ugoWOZd
	 K2ZWRBp8fvK7OhtofXgq0bg+ilKdRISQn+L2EgDZbGQZwKD2ZuIO2sigidVRp4inLrHI/
	 WQI+HiJTnHm8g/NAeveRCYuU6/nDXFXSgeKo/2AlXi/8Y3b4Zq+wmMCQAfg2w+hv7wR9k
	 vrZ1zZ+FwccCCX4zSmxKgvCdQGP1jwykkUh7Zh73B9fdzlSf7sxczjRn3dXlA+PcuvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="N/BxIi3v";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58829606A31D;
	Tue, 15 Dec 2026 08:50:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N/BxIi3v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95A221F00936;
	Tue, 15 Dec 2026 08:50:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797324634;
	bh=aRGRIcTQ36YQNgFtShXQevdaZED6T5ZH29zfyHn8Jvs=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=N/BxIi3v5ZwRAEcwxy7sdjpflO4AxrXOez0MEz65Y6CBukYRhGbqRgeGT1UWUUt8d
	 eclGj65sUnNgfmhnrkpIbIh2TkZJoJLiRkcz3BMY4qMGjZhQE7/fsc0uCdgm5euDCX
	 WeM/XGybDP9PFLK4oD9z0Mv8WcK04xZtmQnvAtbn01vtQS6XX1bSb88Ib4bZf2XR2j
	 olF42n2JUpA7Z46ZvPOML0A0NDf2dp1qiVFiptwNTPbWu6nZdD7TL2jSL3ddQ7NJ2b
	 1yZyNoyxltQCg1acc3jfXb+Hoo31dYT62Hmymh4l0WXWhJ5ksw5q2VLE/o2YQ2MHT+
	 4+c8g0eJS6vDA==
From: Vinod Koul <vkoul@kernel.org>
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Cc: Bard Liao <yung-chuan.liao@linux.intel.com>, 
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, 
 Srinivas Kandagatla <srini@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, linux-sound@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org
In-Reply-To: <20261125103825.936939-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261125103825.936939-1-srinivas.kandagatla@oss.qualcomm.com>
Subject: Re: [PATCH 0/4] soundwire: qcom: fixes and multi-master follow-ups
Message-Id: <179732463215.204293.7590255835151546158.b4-ty@kernel.org>
Date: Tue, 15 Dec 2026 14:20:32 +0530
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


On Wed, 25 Nov 2026 10:38:21 +0000, Srinivas Kandagatla wrote:
> Two pre-existing bug fixes (Cc: stable) picked up while bringing SDCA
> capture up on Glymur-CRD, followed by two multi-master follow-ups on
> the series merged in vkoul/next. Tested on Glymur-CRD.
> 
> Fixes first:
> 
>  - Always set master p_rt->port_params.num/flow_mode/data_mode in
>    qcom_swrm_compute_params(), guard the port-params callback when
>    bps is unset, and bound-check the master port number against
>    ctrl->nports before indexing ctrl->pconfig[].  When the DT marks
>    word-length as SWR_INVALID_PARAM port_params was left zero-
>    initialised, so dpn_set_port_params() was handed port_num == 0
>    and bps - 1 = 0xffffffff was written to DPn_BLOCK_CTRL_1(offset,
>    0), which is outside the DPn register range.  Addresses the same
>    underlying bug as Marek Szyprowski's RB5 report.
> 
> [...]

Applied, thanks!

[1/4] soundwire: qcom: always set master port_params.num
      commit: c447280e4d587145dd669babebc8901f9fcb28f0
[2/4] soundwire: qcom: skip offset2 write when unset
      commit: 03f82dc5f17577990139a14af7de0e99ad6cb321
[3/4] soundwire: qcom: fan out broadcasts on multi-master primary
      commit: a363faa7443797ce727bbb7c79ebf253040ec1b2
[4/4] soundwire: qcom: program SSP period on multi-master primary
      commit: 9f941d00ab5792931dc7c60d7519156fd975a177

Best regards,
-- 
~Vinod


