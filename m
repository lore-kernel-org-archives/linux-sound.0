Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601138;
	b=BxHsgh8QKA7M2OqZX4FyurblnDOPazLPxvrJzYiGwNdJjKpJ27gWyGG3Q8B3EJvuXwn2
	 53VTctPyq5yLWvCMdFmNXdr/a0hucPU2a0Xt/t3ij2XLt+WrhRFRf9n3U4Ghrkn8/3wCe
	 UcpLXLNJMYOP70n/1+JytF2+0qZkZInnyQeQYY3tWCyO1ETRoCtl3DEi5+CyviIfSnKj7
	 BJ0cOEPzoorC0UUQhiddRsbLawqkvtZCR2ua6Z+2Cjr1/sBtzQVR8Ph+/LVFUEMNw+f6i
	 Sa5xJjNpt7WcN0fR0e2GLgKTdLt45McjUrSG1hNqisQpo7Zwc7dBlEanpTfx9gnSyfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601138;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=bY1yjDGOtz3cbZdf2H1TOKR22Z7ArzVSJAMcj7XemUU=;
	b=St1z5nJKWpZ8AerkZqb4JYQbOThgx0KUB3BiKjaRViWbf3P2vQq9kd1FC5ZJ0iMGsd6Q
	 Nx6kKvdd0cABsK0yo9VLga0id/04rAWu3BQhRHIDKJ2+/jhVgxT3lqZQ+o4yA8PWl38V4
	 BzhJro64d2B8fbfUsY1tnSJEVd3CjdYIqV76P2NP65pamysvzkXYWvPfEjqTT/Zx1Vgro
	 oW+3gYWj+D5K0M8HT0zJ3sHM3nuLvdcL6dtXZvuzc597980erhVLkJnow3HxVQRgBzekj
	 bUzx8laJVMPkFR8960G+vlIlm/zFDKzpNaFAcEsn8fPTlDmRxWoVdIcieIKv1HdlxXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Helrrwk7;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8578B606A32D
	for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 13:38:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8578B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Helrrwk7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797601138; x=1829137138;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=bY1yjDGOtz3cbZdf2H1TOKR22Z7ArzVSJAMcj7XemUU=;
  b=Helrrwk7JlQWXSj0ncGFAi/vLLzv7eJOA5/nbjnxs2308tGvLEWRq2/R
   hX+niSkxhyy3fXszHg+JhNrMM5tFMoHfp8wJM8EPdAbLIV98UAIOA4WVL
   e9kcsP+fPdwLOpVYlCvcSKzbsiIbEsp6zIoWK4UfPGLnD+96SKv5erk7F
   bP7Ny8fkqsIcYOQL50LzdJIsxiUjm2WfH9DTtTQH7SdMrHi8xqfvpCvO/
   PMS7JH1lsAuJDOF/y6k/zEguOiDVNAsZAc8zdAU9yFS+cMnkxYpJIt0ox
   LzFnTClnyI3T2IPEZbePH01I2kWkC6PAGM2qp5lh8/rKzJE0wsJf8aC6D
   Q==;
X-CSE-ConnectionGUID: ljy0gw0TRhu3/LgHSc546A==
X-CSE-MsgGUID: N3KfRgTTQU6M6OFtz0Pgbg==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6696459"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6696459"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 05:38:57 -0800
X-CSE-ConnectionGUID: 7htRyotRRdq2DZ2KKiV2IQ==
X-CSE-MsgGUID: fkIkz/RxS/yrNt3K4xAEVQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18062716"
Received: from ncintean-mobl1.ger.corp.intel.com (HELO pujfalus-desk.intel.com) ([10.245.244.198])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 05:38:56 -0800
From: Peter Ujfalusi <peter.ujfalusi@linux.intel.com>
To: vkoul@kernel.org,
	yung-chuan.liao@linux.intel.com
Cc: pierre-louis.bossart@linux.dev,
	linux-sound@vger.kernel.org,
	ckeepax@opensource.cirrus.com
Subject: [PATCH 0/2] soundwire: dmi-quirks: Remove ghost codecs for Lenovo Yoga Slim 7 variant
Date: Fri, 18 Dec 2026 15:38:54 +0200
Message-ID: <20261218133856.28366-1-peter.ujfalusi@linux.intel.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi,

it is known that the following Yoga Slim 7 laptops have a ghost Realtek codec
listed in ACPI. The designs only use Cirrus codecs.

Drop the ghost codecs via quirk for these models:
Lenovo Slim 7 14IPH11 (83QN) - rt722 ghost
Lenovo Yoga Slim 7 14ILL10 (83JX, 83MC and 83NM) - rt711 ghost

Regards,
Peter
---
Peter Ujfalusi (2):
  soundwire: dmi-quirks: add Lenovo Yoga Slim 7 14IPH11 (83QN)
  soundwire: dmi-quirks: Disable ghost rt711 on Lenovo Yoga Slim 7
    14ILL10

 drivers/soundwire/dmi-quirks.c | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

-- 
2.56.1

