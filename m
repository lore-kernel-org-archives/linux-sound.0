Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796360139;
	b=KiyLO5LwrILZWcV5le8JqoNerX/+mH6b06yYAxiXLFqxS3n9kJX+djhchvsRdHZ3MNP3
	 SMyKlk/rtqbciGY9Ixs4LUAMWpNlo03m6Z+P8FgYWjBsNFUEVg5C4SgT0N3JHTMyrbRh2
	 rq6aAxrBsF1MgAVORZ6YgJUnInRFI8YBxWEaJvZ8dCP/Ta78W6aK3TxVxiLhO8Wmw3w1I
	 wlgMDxr2w1aH+GrnPDg/pPkODWYfLxup7Z/ERf1AxWkIqyRie9PEq03tFGHOi2oCQZedR
	 Zv3j5P4DWLKq77XP0KsdjwS4q0EwJCVYHdI7G00E+JMb/ISmep4Qsw49XhOg9Udswgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796360139;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=WmRbKbDcVKirYQFhfNQB1dlCdKiQtR+8qTMOpsYGrg8=;
	b=RIOfim5S0SfU0KbYUR6anLXNatNl+KzjzI/F2unDExb4R5EfqokrPdkVIkZQbiH8ttnU
	 1IYN+F9+HjDdDewVes9PG7raF1m2fEhQzo9VKyvmW5u0vc2Pgmcu98J/6Vz9P0673M8oS
	 RMhMhIa9XlxANiHXYK+SiACPFkC8ASQTsWDPxf6Zem8BNoruzAsbi6rlkCLCA2hWyLA4/
	 M+uXTpwhHd8HBHAHleWuXB/ubYrqlwvQMv1g4euyG1YHDykSHmDW8DCShesaLOcZg5WnK
	 OZ4YLoEvyvwLsOykT+MhvwSJZFrcg1GLz+IjuHpt2rAJWtovGMhVmsouyGZlmNcE7kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ipdWjRA1;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F166606A330;
	Fri,  4 Dec 2026 04:55:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F166606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ipdWjRA1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796360139; x=1827896139;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=WmRbKbDcVKirYQFhfNQB1dlCdKiQtR+8qTMOpsYGrg8=;
  b=ipdWjRA1iq/ZA8PvSfl2gMD3JTBHGEspXwFme5tQ+Gvog+H6iB8VBxwQ
   tDZRhvq/D2XDFcHaVpuBIMIql6ef1Htu/IqO9fPap+DOnwHthsw2Q5Wz5
   xO0GvFr6arndSlZpwGnNLD3PiVCKs+XgQKQXUQ6KxOB0iJ6A86i+I5lUl
   5LVdF3H4Ld7tyE34tkfYxmfWb2+yQ34a4Wt0HzUx4WipdhgJsAT+GJqMy
   DFyPKplvtUXOSMkQJomHm+oAkHVHz06NP6QdyXe2huEv4CqaXLCIzqRdZ
   bOR//yAokFJcnYgwiTLlqPQ/I+JHKzfqgvsmo7GZvQt4xF2JCpBSatbtr
   Q==;
X-CSE-ConnectionGUID: EKSzE5bARCG8IP1LWd7reg==
X-CSE-MsgGUID: fgSZpVqRSSmIUUBh6Bu1zA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5440529"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5440529"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 20:55:38 -0800
X-CSE-ConnectionGUID: gPtPDaVjS8WHhx/BVgTNZw==
X-CSE-MsgGUID: GH7eWlNCQeClT32n4NuJIQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13849395"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa003.jf.intel.com with ESMTP; 03 Dec 2026 20:55:37 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZLKX-00000001jA1-1ruy;
	Fri, 04 Dec 2026 04:55:33 +0000
Date: Fri, 4 Dec 2026 12:54:35 +0800
From: kernel test robot <lkp@intel.com>
To: Sreeraj S Kurup <sreekuttan2156239@gmail.com>, perex@perex.cz,
	tiwai@suse.de, lgirdwood@gmail.com, broonie@kernel.org
Cc: oe-kbuild-all@lists.linux.dev, linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Subject: Re: [PATCH 2/3] ALSA: hda: hdmi_chmap: Update HDMI channel map codec
 read callers
Message-ID: <20261204125206.uCtXT7cD-lkp@intel.com>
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
config: parisc-randconfig-1001-20261204 (https://download.01.org/0day-ci/archive/20261204/20261204125206.uCtXT7cD-lkp@intel.com/config)
compiler: hppa-linux-gcc (GCC) 12.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204125206.uCtXT7cD-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261204125206.uCtXT7cD-lkp@intel.com/

All errors (new ones prefixed by >>):

   sound/hda/core/hdmi_chmap.c: In function 'hdmi_set_channel_count':
   sound/hda/core/hdmi_chmap.c:221:9: error: function declaration isn't a prototype [-Werror=strict-prototypes]
     221 |         int current;
         |         ^~~
   In file included from include/linux/mutex.h:14,
                    from include/linux/kernfs.h:11,
                    from include/linux/sysfs.h:16,
                    from include/linux/kobject.h:20,
                    from include/linux/module.h:22,
                    from sound/hda/core/hdmi_chmap.c:6:
>> arch/parisc/include/asm/current.h:17:17: error: conflicting types for 'get_current'; have 'int()'
      17 | #define current get_current()
         |                 ^~~~~~~~~~~
   sound/hda/core/hdmi_chmap.c:221:13: note: in expansion of macro 'current'
     221 |         int current;
         |             ^~~~~~~
   arch/parisc/include/asm/current.h:8:44: note: previous definition of 'get_current' with type 'struct task_struct *(void)'
       8 | static __always_inline struct task_struct *get_current(void)
         |                                            ^~~~~~~~~~~
   sound/hda/core/hdmi_chmap.c:223:17: error: lvalue required as left operand of assignment
     223 |         current = hdmi_get_channel_count(codec, cvt_nid);
         |                 ^
   cc1: some warnings being treated as errors
--
   hdmi_chmap.c: In function 'hdmi_set_channel_count':
   hdmi_chmap.c:221:9: error: function declaration isn't a prototype [-Werror=strict-prototypes]
     221 |         int current;
         |         ^~~
   In file included from include/linux/mutex.h:14,
                    from include/linux/kernfs.h:11,
                    from include/linux/sysfs.h:16,
                    from include/linux/kobject.h:20,
                    from include/linux/module.h:22,
                    from hdmi_chmap.c:6:
>> arch/parisc/include/asm/current.h:17:17: error: conflicting types for 'get_current'; have 'int()'
      17 | #define current get_current()
         |                 ^~~~~~~~~~~
   hdmi_chmap.c:221:13: note: in expansion of macro 'current'
     221 |         int current;
         |             ^~~~~~~
   arch/parisc/include/asm/current.h:8:44: note: previous definition of 'get_current' with type 'struct task_struct *(void)'
       8 | static __always_inline struct task_struct *get_current(void)
         |                                            ^~~~~~~~~~~
   hdmi_chmap.c:223:17: error: lvalue required as left operand of assignment
     223 |         current = hdmi_get_channel_count(codec, cvt_nid);
         |                 ^
   cc1: some warnings being treated as errors


vim +17 arch/parisc/include/asm/current.h

2214c0e77259b42 Helge Deller 2021-10-15  16  
2214c0e77259b42 Helge Deller 2021-10-15 @17  #define current get_current()
2214c0e77259b42 Helge Deller 2021-10-15  18  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
