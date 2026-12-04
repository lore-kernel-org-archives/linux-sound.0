Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796360079;
	b=droYMIjMoHEYWPy7s1HYpg8dyS1hW9HN85F3A8H0sj0/oHea8+FvLOJtz0LtT8iSJrbP
	 qgnqnTiIV5SoeFPpJU4LDZKQd7B4rJoXkc9choMhK21OToicoKMqy3XnjqH6IuHjfvZ6e
	 SFwERs0yDEkqk/RtjUV2MkJCFidBa+4oywdnEFazrRdcpUKxGVIm7fcSqnaJ2gmeZ/UCR
	 /QD0pUcxDRIIgwNKagQbVJVP4WKzJtfoDmrA6BsKubNcabWepwu83xTICw5hc2oJj8ElI
	 QJs/fp/kXHy9d+jOGtRvc00zRqiXDj5ISG/Qcv0Szmoz3LB4duDnHmYtc4UGmqkFTrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796360079;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=fs2CNfjg9M1EIBtqUWeA2Uk4gaz5Ab6vZyXqrHt9+8Y=;
	b=SIyLBIyx5DrhCrEW/SU5Y7S7t6bNYAey1rj08khOQkAREXyRe6YAErM2+YH5McDQr8Uu
	 qaU1IAM4k7B/SzArY5IhmzrDnNFYz8SExbTympGU1jROz8fXmWh7LQkrJQ8QPZUf7X/8K
	 WLWY47Xo/42eyZEXjaH+RKjuyhjhS90d9FvgHlzEAIpq8p8yaZEDw0a8ne5sHA+W3OBou
	 mLOQCpRzONqBrQchFG9AOubbqlfMHvIEFnYfhb/BK7yw9IbVQuiMvlLLZzCAJNcPMmiuQ
	 nEOPY25gS/qB5thY2uxjLPvQOorBVDmdRf3y839A9+HDCG1RHP4PiiIq0u7pFjh2FyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Msp5y7KP;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2665F606A32C;
	Fri,  4 Dec 2026 04:54:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2665F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Msp5y7KP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796360079; x=1827896079;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=75aFOnvytbo5Ng/byPUCR7klkwFYaPJyg/bhhuSRkdY=;
  b=Msp5y7KP/PoD8kGYyoRd47Z3QsrkIIR5ceYEoc/Fiy/vK9PntbEA0vRt
   OiiAPu3rEatARIkFEgZJJw78OeeyPlPV6mtfjereSpkWW/DoP5tZYhEub
   tTLjTE8tM4VbfbqAscasXew/EVgfcBU/lxZ3B+LBvC9iFQ9HYYEgmFMkm
   tG5sXCTGoDEoYZ0OvJh/GZaegO2sPqYHNm7reTDPO11SFyScEMdmz/mD0
   2+XWdG3ErG3QXmdvlOiXKMQ3y7neEDbE8xymdPTGOODXrYSVh7RNecQS8
   bF1btyLKUf8FUT9vPkr0qrHEbJwghRXrypd6GizoymhYETGObgI5uZqDH
   Q==;
X-CSE-ConnectionGUID: wa0RlxyGQ7udN4E2Y9p7wQ==
X-CSE-MsgGUID: NmeF6RxhQwucYKsZDbgvsg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="51503"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="51503"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 20:54:38 -0800
X-CSE-ConnectionGUID: zrPtTW2PSW6o2GUkTrW90Q==
X-CSE-MsgGUID: /DXtPs8kRzybucsQw5ZblQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5478119"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa010.jf.intel.com with ESMTP; 03 Dec 2026 20:54:36 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZLJZ-00000001j9t-1SY7;
	Fri, 04 Dec 2026 04:54:33 +0000
Date: Fri, 4 Dec 2026 12:54:06 +0800
From: kernel test robot <lkp@intel.com>
To: Sreeraj S Kurup <sreekuttan2156239@gmail.com>, perex@perex.cz,
	tiwai@suse.de, lgirdwood@gmail.com, broonie@kernel.org
Cc: oe-kbuild-all@lists.linux.dev, linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Subject: Re: [PATCH 2/3] ALSA: hda: hdmi_chmap: Update HDMI channel map codec
 read callers
Message-ID: <20261204124504.62MCVj5F-lkp@intel.com>
References: <20261203170741.3873-3-sreekuttan2156239@gmail.com>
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
In-Reply-To: <20261203170741.3873-3-sreekuttan2156239@gmail.com>

Hi Sreeraj,

kernel test robot noticed the following build warnings:

[auto build test WARNING on tiwai-sound/for-next]
[also build test WARNING on tiwai-sound/for-linus broonie-sound/for-next linus/master v7.4-rc5 next-20261203]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Sreeraj-S-Kurup/ALSA-hda-core-Fix-command-creation-error-handling/20261203-170500
base:   https://git.kernel.org/pub/scm/linux/kernel/git/tiwai/sound.git for-next
patch link:    https://lore.kernel.org/r/20261203170741.3873-3-sreekuttan2156239%40gmail.com
patch subject: [PATCH 2/3] ALSA: hda: hdmi_chmap: Update HDMI channel map codec read callers
config: alpha-allyesconfig (https://download.01.org/0day-ci/archive/20261204/20261204124504.62MCVj5F-lkp@intel.com/config)
compiler: alpha-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204124504.62MCVj5F-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261204124504.62MCVj5F-lkp@intel.com/

All warnings (new ones prefixed by >>):

   In file included from ./arch/alpha/include/generated/asm/current.h:1,
                    from include/linux/mutex.h:14,
                    from include/linux/kernfs.h:11,
                    from include/linux/sysfs.h:16,
                    from include/linux/kobject.h:20,
                    from include/linux/module.h:22,
                    from sound/hda/core/hdmi_chmap.c:6:
   sound/hda/core/hdmi_chmap.c: In function 'hdmi_set_channel_count':
   include/asm-generic/current.h:8:45: error: expected ')' before '->' token
       8 | #define get_current() (current_thread_info()->task)
         |                                             ^~
   include/asm-generic/current.h:9:17: note: in expansion of macro 'get_current'
       9 | #define current get_current()
         |                 ^~~~~~~~~~~
   sound/hda/core/hdmi_chmap.c:221:13: note: in expansion of macro 'current'
     221 |         int current;
         |             ^~~~~~~
   sound/hda/core/hdmi_chmap.c:223:17: error: assignment to 'struct task_struct *' from 'int' makes pointer from integer without a cast [-Wint-conversion]
     223 |         current = hdmi_get_channel_count(codec, cvt_nid);
         |                 ^
>> sound/hda/core/hdmi_chmap.c:224:21: warning: ordered comparison of pointer with integer zero [-Wextra]
     224 |         if (current < 0)
         |                     ^
>> sound/hda/core/hdmi_chmap.c:227:17: warning: comparison between pointer and integer
     227 |         if (chs != current)
         |                 ^~


vim +224 sound/hda/core/hdmi_chmap.c

   217	
   218	static void hdmi_set_channel_count(struct hdac_device *codec,
   219					   hda_nid_t cvt_nid, int chs)
   220	{
   221		int current;
   222	
   223		current = hdmi_get_channel_count(codec, cvt_nid);
 > 224		if (current < 0)
   225			return;
   226	
 > 227		if (chs != current)
   228			snd_hdac_codec_write(codec, cvt_nid, 0,
   229					    AC_VERB_SET_CVT_CHAN_COUNT, chs - 1);
   230	}
   231	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
