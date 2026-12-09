Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796789556;
	b=pNd5TBgbbA5h8d+eKbA9aBzJxuTO8NTzUUf1LJ9pAJCrq5ZWuHRwd9kLCzijIUJ5FkAz
	 v8Os1Y5pw3L8/0wAOwP3v+hc/J6Q9gHr/PH5RGqNjvKL9BR3x9QCDwY+YrFpHS1t0aCt4
	 +wsSbr31qvlHIJ2VqaUlKQlnlHpBI1+2EvGYvVxAR4QBFpOkKz6TNj2ldzGIvD9FUxst2
	 o1jrABkpmq6ZVby+yOKWhBl1/1AswP3NbsEd9Ko3+VyTxj22DicexaBK/GXZN5IeVA1xm
	 LsyoeJfUExJhtgcDCSBic9FVzI4KFkT2QM5tdBEo/u2XHtgcBia6BP//6xEhMwr9+Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796789556;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=A8SfQnD6/yDCNmZevVDxqAJg7I/DWuyV7rKPQ0bOpck=;
	b=y4INx0mIOAJomDne8A/yGeEpUjI1elECcVdl0DEzqoQ+XU67uBONz3c8C2CbErFBr+lq
	 DL1eKkjvUspCjbdZI4/Am7aIIJgSpXuFJUzbdlZ/6QGO8hciIluxnIS1rrZoJHdpLd+UP
	 CzdaZaveKk0Mt9dl6vTZB6/ff/107VFVqMUtagIqokoBi33YUjOabEZ7De6psjJ5TTMCY
	 Tb9YNYR25NflhcJDVUea6fctUYhcn224BksEtPaJ5ci6YBjG+51zFBvgjnoWTXJG2aKjL
	 lHb6sV8QdEIDIDZyLJDS7Un17ibSqtrzopuFMfkrLYZO/eTdryb/g0tdzUnVk4GfvYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CHpiDT9O;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0580E606A32D
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 04:12:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0580E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CHpiDT9O
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796789558; x=1828325558;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=A8SfQnD6/yDCNmZevVDxqAJg7I/DWuyV7rKPQ0bOpck=;
  b=CHpiDT9OUwJDHLAB1pRSryMccNFWXsk8nZov4dJe7wSGNTg1SJtZpxBV
   hCuXJT95WPBrNL5RzTEb2R9OMacfNrwPJW0oo5VoUN2tiLw3Z12T9Qf2v
   ZhOnhJMjkk/QsSeWASJtMDpzGa5NaTWDQQkZ9IqjXW0xgh37/67+ph8FR
   zna/KNwcgLwJZRYN+KzFSdjGtILlyG8L8Ns9bkQ6/6kUMcYf7QCk9SLKh
   5XGWyhOLyoEXjSWUd4lcJZiLbY3Ex5RESihhQZVsKWp/bvqICka1WGPFF
   4AtZN77Rw5paq54fcpGUcT3j7/dmQB/pwygPfQ4QCUzOBbj9vvyr/kADz
   Q==;
X-CSE-ConnectionGUID: DjkzymtMTCebv9HATsUGGw==
X-CSE-MsgGUID: ATyN1baKQ7++4QyNlFLcGQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5795156"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5795156"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 20:12:37 -0800
X-CSE-ConnectionGUID: e0MOHwfQSQiebliTTr/qiQ==
X-CSE-MsgGUID: W5whNc//QYCStNSK6GUICg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15307822"
Received: from yungchua-desk.itwn.intel.com ([10.227.8.136])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 20:12:34 -0800
From: Bard Liao <yung-chuan.liao@linux.intel.com>
To: broonie@kernel.org,
	tiwai@suse.de
Cc: linux-sound@vger.kernel.org,
	bard.liao@intel.com,
	peter.ujfalusi@linux.intel.com,
	stefan.ghetu@nxp.com,
	daniel.baluta@nxp.com
Subject: [PATCH] ASoC: SOF: keep the topology module parameter on DT platforms
Date: Wed,  9 Dec 2026 12:12:25 +0800
Message-ID: <20261209041225.3801811-1-yung-chuan.liao@linux.intel.com>
X-Mailer: git-send-email 2.43.0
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

From: Stefan Ghetu <stefan.ghetu@nxp.com>

A topology name given with the tplg_filename module parameter is saved
in sof_pdata->tplg_filename before the machine is selected. On DT
platforms sof_of_machine_select() then overwrites it unconditionally
with the machine table entry, so the parameter is ignored.

With an IPC type override this also breaks the IPC selection: the file
check looks for the machine's default topology in the IPC4 topology
directory, does not find it and falls back to IPC3, e.g. on i.MX8MP:

  sof-audio-of-imx8 3b6e8000.dsp: Using fallback IPC type 0 (requested type was 1)

Only take the machine's topology name when none was given, as the HDA
machine selection already does.

Fixes: 6c393ebbd74a ("ASoC: SOF: core: Implement IPC version fallback if firmware files are missing")
Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
Reviewed-by: Daniel Baluta <daniel.baluta@nxp.com>
Signed-off-by: Bard Liao <yung-chuan.liao@linux.intel.com>
---
 sound/soc/sof/core.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/sound/soc/sof/core.c b/sound/soc/sof/core.c
index 79e63f3fbce9..8722c684f3e4 100644
--- a/sound/soc/sof/core.c
+++ b/sound/soc/sof/core.c
@@ -191,7 +191,9 @@ static struct snd_sof_of_mach *sof_of_machine_select(struct snd_sof_dev *sdev)
 
 	for (; mach->compatible; mach++) {
 		if (of_machine_is_compatible(mach->compatible)) {
-			sof_pdata->tplg_filename = mach->sof_tplg_filename;
+			/* keep a topology name given as a module parameter */
+			if (!sof_pdata->tplg_filename)
+				sof_pdata->tplg_filename = mach->sof_tplg_filename;
 			if (mach->fw_filename)
 				sof_pdata->fw_filename = mach->fw_filename;
 
-- 
2.43.0

