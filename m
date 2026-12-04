Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796358755;
	b=fAWa/ZY6bC4f+XJ87bC0H7yQb4Xxs+6+R+AIkgr0hvTr/7jr0BHKfOUlj9ft1eY8q9OT
	 VXB/IQiOxNQTchjy8Zuh+e0krxGM0huImBC5+j9XZc/rZmXuzjCSvRQTc8Kh8lahqYKHM
	 K7QE42gWXFxhHY9jZQvPs3C6JUe+Hq/zLzvn5sYp82oCSp3P9vGIK2jnsfb6U5gJ3f8DC
	 lpRiTYN+2FxGHIJ1bbxC9aQX1cheWyuk4Gi0sRcI1EVIUsqlSOZrXoPQ8ReMfaExYYajc
	 PqF4KTRUXLlfmMNDKL8lZFdOrYiQRfxK9yXIkhOsw5hP8tbfcGzIPGulJewHpehFSlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796358755;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=3y07isP2P3z2MJGmRm9E8dZ/ZAP3fLIHwtu44TYodIk=;
	b=F/YmvbYqhpWZWUjXQ3kRqAy0AZ/YTT3N7UTpBXh2goG5jcAifzitRS5wlsxYVmzDA++w
	 hDxbcDa205XdEUDwRoG8nP+dLuoiieewCKusTULjZj7n6WuavK0plS8YIzb1i+U25nOi/
	 GNXcy8C2U4dohlpcobC3a1KG02JjmrEPQYgInH2SYAtEZcmQWHkpjYFgNt23VHn7vZMZm
	 SS8G36eBiFOLMw8C36rQLeYDv0yPehobxb40ug2Smh+sQ5IkF3xtidmvhj5C0IJ+AykIU
	 VUtKOo7F7d364AuMhytWZOok6QXwqIhyLVXjDS5Ak8/o/sFOyW0gvyGCrcCKQKk+Lcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=C9jsgMRF;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36B03606A32D;
	Fri,  4 Dec 2026 04:32:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36B03606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=C9jsgMRF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796358754; x=1827894754;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=3y07isP2P3z2MJGmRm9E8dZ/ZAP3fLIHwtu44TYodIk=;
  b=C9jsgMRF3JjW9ONga2USbCXqfzuI+U3EC9KKz7Qlk5klt+Tojk92TOk7
   P8QDGia4WiDX9rFY7vG81O5d8pmaBXJwGxuMm2p8ewuekRVqbv+TIBuWV
   5egyahzpOGI3OlQxUQF0sjXmAj6BpYZbQ6ddW54f3++vX4rA7KFW+j9lZ
   +jt1uDoM8nupmLx9w9XWpyfMcMc+U84sInZqZFU8jEJzjg/DzH56qlj9S
   Z8Tbu773v7AY9pCzCSV7VkqgZfoGuneQLu8IWfejooncu7HJyECAZmanQ
   BD9PHyqxewwGvmz+qhdljjwf06B3Ahhlxp3f6JYW7Gw6LMEIC5nXXdyxt
   w==;
X-CSE-ConnectionGUID: tiniSMWnS5me1D74o/D5NQ==
X-CSE-MsgGUID: B/DJdInmSAGKQpbapUqIPA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5332202"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5332202"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 20:32:33 -0800
X-CSE-ConnectionGUID: hp7y9DdRRjGUPikK7K116w==
X-CSE-MsgGUID: zgi58qExRo+lBLHMH5ZL7Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14109259"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa008.fm.intel.com with ESMTP; 03 Dec 2026 20:32:31 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZKyB-00000001j6P-3vpF;
	Fri, 04 Dec 2026 04:32:27 +0000
Date: Fri, 4 Dec 2026 12:32:07 +0800
From: kernel test robot <lkp@intel.com>
To: Sreeraj S Kurup <sreekuttan2156239@gmail.com>, perex@perex.cz,
	tiwai@suse.de, lgirdwood@gmail.com, broonie@kernel.org
Cc: oe-kbuild-all@lists.linux.dev, linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Subject: Re: [PATCH 2/3] ALSA: hda: hdmi_chmap: Update HDMI channel map codec
 read callers
Message-ID: <20261204122112.w6qucz7q-lkp@intel.com>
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

kernel test robot noticed the following build errors:

[auto build test ERROR on tiwai-sound/for-next]
[also build test ERROR on tiwai-sound/for-linus broonie-sound/for-next linus/master v7.4-rc5 next-20261203]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Sreeraj-S-Kurup/ALSA-hda-core-Fix-command-creation-error-handling/20261203-170500
base:   https://git.kernel.org/pub/scm/linux/kernel/git/tiwai/sound.git for-next
patch link:    https://lore.kernel.org/r/20261203170741.3873-3-sreekuttan2156239%40gmail.com
patch subject: [PATCH 2/3] ALSA: hda: hdmi_chmap: Update HDMI channel map codec read callers
config: powerpc64-randconfig-1000-20261204 (https://download.01.org/0day-ci/archive/20261204/20261204122112.w6qucz7q-lkp@intel.com/config)
compiler: powerpc64-linux-gcc (GCC) 11.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204122112.w6qucz7q-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261204122112.w6qucz7q-lkp@intel.com/

All errors (new ones prefixed by >>):

   sound/hda/core/hdmi_chmap.c: In function 'hdmi_set_channel_count':
   sound/hda/core/hdmi_chmap.c:221:9: error: function declaration isn't a prototype [-Werror=strict-prototypes]
     221 |         int current;
         |         ^~~
   In file included from include/linux/sched.h:12,
                    from arch/powerpc/include/asm/elf.h:8,
                    from include/linux/elf.h:6,
                    from include/linux/module.h:20,
                    from sound/hda/core/hdmi_chmap.c:6:
>> arch/powerpc/include/asm/current.h:26:17: error: conflicting types for 'get_current'; have 'int()'
      26 | #define current get_current()
         |                 ^~~~~~~~~~~
   sound/hda/core/hdmi_chmap.c:221:13: note: in expansion of macro 'current'
     221 |         int current;
         |             ^~~~~~~
   arch/powerpc/include/asm/current.h:15:35: note: previous definition of 'get_current' with type 'struct task_struct *(void)'
      15 | static inline struct task_struct *get_current(void)
         |                                   ^~~~~~~~~~~
   sound/hda/core/hdmi_chmap.c:223:17: error: lvalue required as left operand of assignment
     223 |         current = hdmi_get_channel_count(codec, cvt_nid);
         |                 ^
   cc1: some warnings being treated as errors
--
   hdmi_chmap.c: In function 'hdmi_set_channel_count':
   hdmi_chmap.c:221:9: error: function declaration isn't a prototype [-Werror=strict-prototypes]
     221 |         int current;
         |         ^~~
   In file included from include/linux/sched.h:12,
                    from arch/powerpc/include/asm/elf.h:8,
                    from include/linux/elf.h:6,
                    from include/linux/module.h:20,
                    from hdmi_chmap.c:6:
>> arch/powerpc/include/asm/current.h:26:17: error: conflicting types for 'get_current'; have 'int()'
      26 | #define current get_current()
         |                 ^~~~~~~~~~~
   hdmi_chmap.c:221:13: note: in expansion of macro 'current'
     221 |         int current;
         |             ^~~~~~~
   arch/powerpc/include/asm/current.h:15:35: note: previous definition of 'get_current' with type 'struct task_struct *(void)'
      15 | static inline struct task_struct *get_current(void)
         |                                   ^~~~~~~~~~~
   hdmi_chmap.c:223:17: error: lvalue required as left operand of assignment
     223 |         current = hdmi_get_channel_count(codec, cvt_nid);
         |                 ^
   cc1: some warnings being treated as errors


vim +26 arch/powerpc/include/asm/current.h

584224e4095d8a include/asm-powerpc/current.h      David Gibson    2005-11-09  14  
5fe8e8b88e68e5 include/asm-powerpc/current.h      Hugh Dickins    2006-10-31  15  static inline struct task_struct *get_current(void)
5fe8e8b88e68e5 include/asm-powerpc/current.h      Hugh Dickins    2006-10-31  16  {
5fe8e8b88e68e5 include/asm-powerpc/current.h      Hugh Dickins    2006-10-31  17  	struct task_struct *task;
5fe8e8b88e68e5 include/asm-powerpc/current.h      Hugh Dickins    2006-10-31  18  
e354d7dc81d0e8 arch/powerpc/include/asm/current.h Nicholas Piggin 2019-06-13  19  	/* get_current can be cached by the compiler, so no volatile */
e354d7dc81d0e8 arch/powerpc/include/asm/current.h Nicholas Piggin 2019-06-13  20  	asm ("ld %0,%1(13)"
5fe8e8b88e68e5 include/asm-powerpc/current.h      Hugh Dickins    2006-10-31  21  	: "=r" (task)
5fe8e8b88e68e5 include/asm-powerpc/current.h      Hugh Dickins    2006-10-31  22  	: "i" (offsetof(struct paca_struct, __current)));
5fe8e8b88e68e5 include/asm-powerpc/current.h      Hugh Dickins    2006-10-31  23  
5fe8e8b88e68e5 include/asm-powerpc/current.h      Hugh Dickins    2006-10-31  24  	return task;
5fe8e8b88e68e5 include/asm-powerpc/current.h      Hugh Dickins    2006-10-31  25  }
5fe8e8b88e68e5 include/asm-powerpc/current.h      Hugh Dickins    2006-10-31 @26  #define current	get_current()
584224e4095d8a include/asm-powerpc/current.h      David Gibson    2005-11-09  27  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
