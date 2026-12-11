Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004883;
	b=aH7lvXs+zdumJV0xd46IZRrN0J2xdD7JaMVmF8FEgyLPHLYNNcwHwyx7ZYxyJeUJQ5ig
	 XIhSeqnUZ3tEMO2xyI2gRNbTrYRxpJ+IG7D5rmX502biCHcOR7tV8H1ottuNvUehOBwQU
	 TX0jK33vYswdxcGWmqQBB9qE4FU/Yl0CuIzr4q9gOAjyGfqaok8PdgGd1+9781V8dtfTB
	 OaSRTOl+ZIc9vkOPY86N4UTsfawjBwzRqMVrtmsZcUGvR77/9jfwm0HMIPuWkWoiWy2yC
	 +2bov190ioIq5TUyVEXEuHhBWhxKG3Dp+74IR6fPMgpaaWIrbYXPd1DqvQLU0KWNKUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004883;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=oqsUDUp+n0YejEoQbxxzBXgGhTPFiDC31PoKZcwTlZc=;
	b=VP1oJr8oslGyiyh3MgDGJ7yQz4PN1rNoHkk5NgQs5nWn4Ubtr6e1ugTyMVwetmPogIeF
	 E+61m8cMdaxp2xMzisanZnqCcei9lEnmsgknabV3Dmavukg82ZmwmYK12K+ouLUpRoGW8
	 32zB9C/yQ15tDLUC7L9+x0QQAmmGmRTNeuV02PqlEmoq93PjvG0nroRAlNfTBM794nsb0
	 /ircH+2tVv4Gd311SWRfDAp42yyfI7WKcROBXG1B7QlgTM6yVqp4nNFQ+vyIXIRt+/+Cl
	 FD8eRNlgnmxb5Ti+izVTwOnS1jRhJORsfKRrZ+WcgMYf4VMLCGoQtVx5mZEPaUDP+cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EtS7JMSK;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A6A0606A31A;
	Fri, 11 Dec 2026 16:01:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A6A0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EtS7JMSK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797004884; x=1828540884;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=oqsUDUp+n0YejEoQbxxzBXgGhTPFiDC31PoKZcwTlZc=;
  b=EtS7JMSKgUez9fMy1/IXIcsF/Bk8wwMAVTCqxZPXVOzby6Q8LorRk7aG
   XmH5xyLxdf6YHikk/xQL/wzkWZ/9ntN3lbAtFbZXcuT+cH9eRig8VjoXi
   FAWYYFK1qMXlB9ZSRGQN7oW+4MUBrHFmtBEzRNa1GNWIc62BqDTYVLUrh
   SaSox8UrNV22agaAsCtbLCYmeQRQw5IY78zKZGRBSk+NkHvfoKT/QKnUo
   DCsavTk1g8lSg16QmknKyz8YNHgLdK/K2ikBE+6klwTYLRAT1fuMMBWmZ
   /P0h3jVfsZaPAToxXhr4rkXnA8wViDlyTfntsTgHRkROBjRF4fNLjUPEo
   A==;
X-CSE-ConnectionGUID: Jiq3W5LPQmeZTqzj3TDglg==
X-CSE-MsgGUID: 09cSFzPQRO+NPRS6GIIMCg==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6053004"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="6053004"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 08:01:23 -0800
X-CSE-ConnectionGUID: rgNa1nxRTWeaU74I4EhmjA==
X-CSE-MsgGUID: v1GVtXowRAKUTbzG0EHx4g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15676745"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO [10.245.244.213]) ([10.245.244.213])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 08:01:20 -0800
Message-ID: <da3e53a1-1928-4681-be07-7c21a87d1caf@linux.intel.com>
Date: Fri, 11 Dec 2026 18:01:17 +0200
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
Subject: Re: [PATCH v8 1/4] usb: xhci: sideband: fix ring sg table for
 sub-page TRB segments
To: Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
 Mathias Nyman <mathias.nyman@intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
 Michal Pecio <michal.pecio@gmail.com>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-sound@vger.kernel.org
References: <20261201-16k_offload_v1_b4-v8-0-aad08c457d7e@oss.qualcomm.com>
 <20261201-16k_offload_v1_b4-v8-1-aad08c457d7e@oss.qualcomm.com>
Content-Language: en-US
From: Mathias Nyman <mathias.nyman@linux.intel.com>
In-Reply-To: <20261201-16k_offload_v1_b4-v8-1-aad08c457d7e@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/26 00:56, Wesley Cheng wrote:
> xhci_ring_to_sgtable() populated its sg_table via dma_get_sgtable()
> per segment and sg_alloc_table_from_pages(), both of which only
> operate at whole PAGE_SIZE granularity. Since TRB_SEGMENT_SIZE (4096)
> can be smaller than PAGE_SIZE, these helpers describe a full page for
> each ring segment on larger-PAGE_SIZE kernels (16K/64K), and cannot
> correctly represent segments that share the same physical page.
> 
> Build the sg_table directly instead: allocate one sg entry per ring
> segment with sg_alloc_table(), and fill each entry explicitly with
> sg_set_page() using the segment's own page, TRB_SEGMENT_SIZE as the
> length, and offset_in_page() for the exact intra-page offset. Walk the
> table with for_each_sg() so this also works for chained sg tables.
> 
> Fixes: de66754e9f80 ("xhci: sideband: add initial api to register a secondary interrupter entity")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Wesley Cheng <wesley.cheng@oss.qualcomm.com>

I'll cherry pick this 1/4 patch for 7.5-rvc1 to get this a bit forward

Thanks
Mathias

