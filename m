Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798127110;
	b=ozDsLw4hcqARcaRLTbYeK9xCqfknSofznhIduFVLZrnDE9+b3QEgicWZeFgxaxNugKat
	 4TFBgwf4ejx1mZEXjsc1kBeMiN92ImxvkGR6Yhj07pZIy8XAP1MqRvSQ5XO3TOH7VEcv6
	 4ut1hpUHTg9NZ2wrDAzndGQdaJLGfOBBoAd7c6XeaYEwcYDgF3OBy6qsEsNeIc65WOAWV
	 7axuDGRuU+yGQmTFHsZp/74RHJ4GVYCDe6ITuh9QAgIGZybaPsor1dZnNsPXmzFvRlInL
	 JTTDkp4n887Y+rMWjVVH9VeFy5Q2i58RkCgOeqmMn8vAN0ybAo/QiXlNzO5Ih3MXk4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798127110;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=ZJnWFRXrYTK2zBmuaxhZxvEvc7ZJu050NHrXnms5iIc=;
	b=Lxh1sTsYXBANGyK5fq0LRfcUkR+3V/b4+SSd4kHsAxoBzq+qVgTGU7IqROH396zt1ryO
	 m4ethP1C6gnXcLPsVKRg4KJkMB+PloiHo1KQbfLsiMbeULntNnz+TmMzNsKukBwASVCi5
	 CNPYq+LujDxVa560j0czMNjGJBq81ZpRvnVXvsUgRWrs9Hpay8nwTeK8J4q6XrLFq21fk
	 CbnG+P2hDL3jisPqU/IcETca9GC1ANukqx7X/Yz3HqM6laDk+irHUJ27Pm1N7mEBXb1Bl
	 f7WW7ktPWLi1QOPY1jE7dgdnpKGrF+zHklQjZLzaOVXg+sr9kOG8599pNSjyq90BpvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cPAu5ls3;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A17AB606A32A;
	Thu, 24 Dec 2026 15:45:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A17AB606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cPAu5ls3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798127108; x=1829663108;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=ZJnWFRXrYTK2zBmuaxhZxvEvc7ZJu050NHrXnms5iIc=;
  b=cPAu5ls3BjE9p8xYFX2roq2aj+rw7LWmfzrIv83EHzQiicvLolYlDTiM
   /0S7R4AXRj2mx/7hbVRlPW7bBfLfmgqBycVYADLcCzRARhXiiFBCLwwfu
   +XgHxtkT460wIxJ2mBTVxfK1Vun1PnyDFbWd050aPvvHKTzQdt9QBAIU1
   q1mL/RFpJiafTUaxn0ssCBxI6D5j5zw/5zPJCsYhrK0W7l3N2MP/L7tXI
   1oAd132nHfexTkddYxDcUdhjsEPlzeH/E4xEOGtVMHedNlf1CBLa0MukH
   XSpYJ3OsCkLMbf/M17w1xuKu1ApaMMHZ/Ggw8ym5Dtq58KEf/un5Ttor0
   A==;
X-CSE-ConnectionGUID: J8+KhwryR0C762MFc9gM2w==
X-CSE-MsgGUID: m/BDtvUvRQuQbawHyaO/rA==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7238383"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7238383"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 07:45:07 -0800
X-CSE-ConnectionGUID: ud2QZ95yR7S41ct1BPjmBA==
X-CSE-MsgGUID: kucH8RTSSIqunSDMCvDcIQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="19726560"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 24 Dec 2026 07:45:05 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgl02-000000001sd-06o1;
	Thu, 24 Dec 2026 15:45:02 +0000
Date: Thu, 24 Dec 2026 16:44:26 +0100
From: kernel test robot <lkp@intel.com>
To: "G.Murdzheff" <g.murdzheff@terazid.com>, broonie@kernel.org,
	Vijendar.Mukunda@amd.com
Cc: oe-kbuild-all@lists.linux.dev, venkataprasad.potturu@amd.com,
	lgirdwood@gmail.com, perex@perex.cz, tiwai@suse.com,
	linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ASoC: amd: acp70: add rt721 + 2x tas2783 on link 0 for
 ASUS UX3480KA
Message-ID: <20261224163436.MGUVDyYB-lkp@intel.com>
References: <20261224072049.82958-1-g.murdzheff@terazid.com>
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
In-Reply-To: <20261224072049.82958-1-g.murdzheff@terazid.com>

Hi G.Murdzheff,

kernel test robot noticed the following build errors:

[auto build test ERROR on broonie-sound/for-next]
[cannot apply to linus/master v7.4 next-20261221]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/G-Murdzheff/ASoC-amd-acp70-add-rt721-2x-tas2783-on-link-0-for-ASUS-UX3480KA/20261224-092049
base:   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-next
patch link:    https://lore.kernel.org/r/20261224072049.82958-1-g.murdzheff%40terazid.com
patch subject: [PATCH] ASoC: amd: acp70: add rt721 + 2x tas2783 on link 0 for ASUS UX3480KA
config: x86_64-randconfig-2003-20261224 (https://download.01.org/0day-ci/archive/20261224/20261224163436.MGUVDyYB-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261224/20261224163436.MGUVDyYB-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261224163436.MGUVDyYB-lkp@intel.com/

All errors (new ones prefixed by >>):

>> sound/soc/amd/acp/amd-acp70-acpi-match.c:799:45: error: redefinition of 'rt721_l0u0_tas2783x2_l0u8b_adr'
     799 | static const struct snd_soc_acpi_adr_device rt721_l0u0_tas2783x2_l0u8b_adr[] = {
         |                                             ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   sound/soc/amd/acp/amd-acp70-acpi-match.c:764:45: note: previous definition of 'rt721_l0u0_tas2783x2_l0u8b_adr' with type 'const struct snd_soc_acpi_adr_device[3]'
     764 | static const struct snd_soc_acpi_adr_device rt721_l0u0_tas2783x2_l0u8b_adr[] = {
         |                                             ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>> sound/soc/amd/acp/amd-acp70-acpi-match.c:824:43: error: redefinition of 'acp70_rt721_l0u0_tas2783x2_l0u8b'
     824 | static const struct snd_soc_acpi_link_adr acp70_rt721_l0u0_tas2783x2_l0u8b[] = {
         |                                           ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   sound/soc/amd/acp/amd-acp70-acpi-match.c:790:43: note: previous definition of 'acp70_rt721_l0u0_tas2783x2_l0u8b' with type 'const struct snd_soc_acpi_link_adr[2]'
     790 | static const struct snd_soc_acpi_link_adr acp70_rt721_l0u0_tas2783x2_l0u8b[] = {
         |                                           ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~


vim +/rt721_l0u0_tas2783x2_l0u8b_adr +799 sound/soc/amd/acp/amd-acp70-acpi-match.c

   798	
 > 799	static const struct snd_soc_acpi_adr_device rt721_l0u0_tas2783x2_l0u8b_adr[] = {
   800		{
   801			.adr = 0x000030025D072101ull,
   802			/*
   803			 * On this platform speakers are provided by two TAS2783 amps.
   804			 * Keep rt721 as UAJ + DMIC only.
   805			 */
   806			.num_endpoints = ARRAY_SIZE(jack_dmic_endpoints),
   807			.endpoints = jack_dmic_endpoints,
   808			.name_prefix = "rt721",
   809		},
   810		{
   811			.adr = 0x0000380102000001ull,
   812			.num_endpoints = 1,
   813			.endpoints = &spk_l_endpoint,
   814			.name_prefix = "tas2783-1",
   815		},
   816		{
   817			.adr = 0x00003B0102000001ull,
   818			.num_endpoints = 1,
   819			.endpoints = &spk_r_endpoint,
   820			.name_prefix = "tas2783-2",
   821		},
   822	};
   823	
 > 824	static const struct snd_soc_acpi_link_adr acp70_rt721_l0u0_tas2783x2_l0u8b[] = {
   825		{
   826			.mask = BIT(0),
   827			.num_adr = ARRAY_SIZE(rt721_l0u0_tas2783x2_l0u8b_adr),
   828			.adr_d = rt721_l0u0_tas2783x2_l0u8b_adr,
   829		},
   830		{}
   831	};
   832	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
