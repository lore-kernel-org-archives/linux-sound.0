Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329494;
	b=wiPa/J8u/rQnprjIuPhdJuj1JfqKRUy9IdtoVsNHY3sSL9oU6dE1BXYdwsZlAvZ+xDvv
	 Dx2uCtQkBcm/+1jpIJ727Y3Cfwk7gukcT0eXOnZSWXYfGCT1DBvSU3c/QpoihAAIBobj0
	 fVZcLLz761y4HycSVA/wnVTBlX488vYJUOf1LYqOTB89+qMiVsEp+BVgeL1Bm1sxQSlOj
	 ixKVyVhSxyJGvYfma7jvRPMnKrGTJaP8+ba9KBG49Wl82IR0G0Ntk+Gtqm4KXd7GphimI
	 OtF5e14qIJYbx2FFMkc6TO0E1s/QzlKcwF785kWK0iR0TmUwFrLptq3UIQ0upC1yb4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329494;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=nSxU+r7S5BUDAc0RFgHTqYdi+fxX7skrze0nJ5k1qA4=;
	b=CNGCXwkUHn49RzzTtcqPaurFIZ2t+5kt+SthBuj8DkGJ3SaAD9ohI+RCwfUvB6+WCPwh
	 4Uh1fq3SjnGgKn38uEYVs1mgPMuDt/QanOIyCCMjrZ1pvOm1Cgza6OZLDoQ4WDVXaOA01
	 5iS/mHv7x+DjoSqZNAD4M/2TN6YOTUZq/hk1Fy1j9i+dLk7nFZ5a6TizBCAG8RyvFCGNn
	 4ofQ9hZZGnwWleUVa4fA73DPP34BADAyD8ds7RbZx7DNqWY07SroiJp+qD9Gh7B4kx1xc
	 HM3qlk0jZKdUaLQSjMsx6C131zuDJu1VeznzGvQKIbywyesMrOTEsBF8WHubAI3Td/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="A/SzD0sk";
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40DB9606A31D
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 10:11:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40DB9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=A/SzD0sk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797329494; x=1828865494;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=nSxU+r7S5BUDAc0RFgHTqYdi+fxX7skrze0nJ5k1qA4=;
  b=A/SzD0sk80cSiWGzeYUW2WsMuEmQbyprLU909/V8NQ5AGXmL43Xlktnp
   teDCqkTkI4pasrOUGSaCUJiDllHbtWkK6rnp5J4NdlilVQE0apCxdDE4F
   hO3YCBbfbhIGjMHatwuRS99uMinLZDhz4rPiDilJlWzKFAa48zyzUfqzZ
   AviB2YGJMobgT+L0rx/CF/sY3lYZFQpxacQxvcukzxqOTXr8HytBOLEQF
   zV+8SYXiDZ3J5iVxOd3RVaEMV4V0NqAKen+83mu9FcacU5ww9GmDbIMSR
   UuHbKYUIxIEsYueq706JZlrdBdi11C9whkfQSMKLSA5JlQ6jk8VMrJnBR
   A==;
X-CSE-ConnectionGUID: a6N21WZISGWlaibIdQdrFQ==
X-CSE-MsgGUID: +1BWRcLmSmirG4hTCr/3dg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6374805"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6374805"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 02:11:32 -0800
X-CSE-ConnectionGUID: cA7Hb7K6SSS4BKPFC74omg==
X-CSE-MsgGUID: pHZ/Z03jSsKbiBU9FG/OoQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="17171320"
Received: from hrotuna-mobl2.ger.corp.intel.com (HELO [10.245.244.60]) ([10.245.244.60])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 02:11:28 -0800
Message-ID: <ea74d28e-3244-4460-aae6-cb2a85414057@linux.intel.com>
Date: Tue, 15 Dec 2026 12:11:15 +0200
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5] ASoC: SOF: ipc4-control: Handle TOCTOU in
 sof_ipc4_bytes_ext_put()
To: Syh-Xiong <1850029304@qq.com>, lgirdwood@gmail.com,
 yung-chuan.liao@linux.intel.com, daniel.baluta@nxp.com, broonie@kernel.org,
 perex@perex.cz, tiwai@suse.com, sound-open-firmware@alsa-project.org,
 linux-sound@vger.kernel.org
Cc: kai.vehmanen@linux.intel.com, pierre-louis.bossart@linux.dev,
 Vijendar.Mukunda@amd.com, bailideng@google.com
References: <tencent_0D09965CCC38B82BCC42687FD167B71B4406@qq.com>
Content-Language: en-US
From: =?UTF-8?Q?P=C3=A9ter_Ujfalusi?= <peter.ujfalusi@linux.intel.com>
In-Reply-To: <tencent_0D09965CCC38B82BCC42687FD167B71B4406@qq.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 15/12/2026 04:07, Syh-Xiong wrote:
> The function validates the ABI header from one userspace read and then
> copies the payload from the same user pointer, so concurrent modification
> of the user buffer can make the copied data->size differ from the
> validated value. The unchecked size is later used as a length when sending
> the payload to the DSP, causing an out-of-bounds read of kernel memory.

Thank you, the double fetch is real and has been there since the bytes
control support was added.

> Data is also written into the live scontrol->ipc_control_data before being
> validated and without holding swidget->setup_mutex, which exposes it to
> concurrent widget setup and races on the backup handling in the error path.

This is a separate issue and should be a separate patch. Please send v6
as a two-patch series:

1/2: copy the TLV payload once and validate the kernel copy:
     vmemdup_user(), header.length covers the ABI header, data->size
     within max_size and within header.length. The data->size vs
     header.length check matches the IPC3 fix that was just merged in
     the SOF tree:
     https://github.com/thesofproject/linux/pull/5871

2/2: hold swidget->setup_mutex over the backup handling, the update of
     scontrol->ipc_control_data and the IPC. Keep the user copy from 1/2
     outside the lock as you have it now, so we never fault on user
     memory while holding setup_mutex.

Baili Deng (Cc'd) has a locking change for the same race pending in the
SOF tree, also carried in ChromeOS:
https://github.com/thesofproject/linux/pull/6100
Baili, it would be great if you could test v6 with your reproducer.

[...]

> 
> Fixes: a062c8899fed ("ASoC: SOF: ipc4-control: Add support for bytes control get and put")
> 
> Signed-off-by: Syh-Xiong <1850029304@qq.com>

No blank line between Fixes: and Signed-off-by:. Please also add
Cc: stable@vger.kernel.org. For 2/2 the Fixes: tag should point to
db38d86d0c54 ("ASoC: sof: Improve sof_ipc4_bytes_ext_put function"),
which introduced the backup handling.

On the process side, as Mark already said: five versions in one day, with
no changelog for most of them, makes this hard to review. Please wait for
review from people before resending. Fixing the latest AI bot comment
and reposting within the hour is not review. Include a full v1->vN
changelog under the --- line, and base the series on Mark's for-next
branch.

Regards,
Péter

