Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256201;
	b=ESjb1TNO9SRH+VOF5FG+M1v03qNk8O+3NMHNHaPGsQHVltZ0fx71L/d1Fs4dVFrEqYlo
	 Nqnq9GWiEbfXL7+8fWRzo4l2EUJ7AELRNM+kGQ9QfGOEkYDQlN9TCJ06Y65ZLAm7uKwnO
	 JEDZPpFI9HiOvKg2Bd1UA0EZPLsAI9msnI0/nG5jRFFNnIxze1bhqbPcxsQafbUHpvFeR
	 MDK44/ZHncRdAvgg34Fu0zQsq71VJINXsEDLyK3fYaxIvYxgApAo5BegFNzhrAF0JeAeN
	 rj+wgb6TiaJPNu+yQV+LezTJS2SHzgresxOQqDBb+ea0eBCz1DRZzkm+y83aZfB3PHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256201;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=wbsxR481pCrvxHGQEQ3zdwNuMuY6RhmxchmgjYRuRZo=;
	b=5tKtMRluQ5EtuFkUuSs7eqiTXDCykgwTJP4XQdBrz6AKIWw34bmTL8fy8TFy/OuSyKH4
	 yUxX/2z+ghGPrnksaARqVdnkRPH0pCNEvM14u57gBcwBOWeZysQg8QJXse6v/mcXMycB7
	 kG9t9pZNhQP8Vw+ckIetMTfy0UUtbdtshWwQcaISRwW4fsRu+YkL17e0LqFIa2I8vHEzP
	 st3ReagoAYNuYtNmn1vIoh6ezlYlHM5wm1fc23kx9bZ7Ku0Afgz5aszTdGd89ke/NBpSl
	 FEFivtu7K/eTROJvTKQzy4U+BxQ98VUIOzfvQAWvm9ysJ4b9YC3tJXVCEi5oooTxBnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Qo1l0tDl;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD224606A31D;
	Mon, 14 Dec 2026 13:50:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD224606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Qo1l0tDl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797256201; x=1828792201;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=wbsxR481pCrvxHGQEQ3zdwNuMuY6RhmxchmgjYRuRZo=;
  b=Qo1l0tDlBQtmn9hgUxGWnrLTgCSTbFufOZ/TGt4EGyCL+worgETkC/Ye
   +bsyBE3vPr+LWwvgl17J7/gjMdnpaiQrR2a/1oSpOKtM02CGcg9eptuSn
   qYFo/1Qzx2TbArhX4Z9zbH4HN+7OJnlLxaF9Nwlu1nGABdf7w/pXcfZNj
   nbNcNKD07DDhsYZhtPVBcdTIlwTSRnCNCC2wyHwNwaJizOJwEKlsNogzU
   1pfRO23TzLYmfA4zq6Y0sBe6LEED8rT6F4TgB9cBMtOINsl7iJfa5pGc+
   wfhCIIb4JxZ2Gva8kJgyXJe0m/tWYcPmUYF7y+hPcmdJXq6eHJZ+kGbW0
   A==;
X-CSE-ConnectionGUID: o+AttEMiQv+EAVFS1yyj+Q==
X-CSE-MsgGUID: p5YX0C4+SpuoWG8AWcC68w==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6278261"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6278261"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 05:50:00 -0800
X-CSE-ConnectionGUID: mTHwpOhcT7+wVis8Yju7wA==
X-CSE-MsgGUID: QI79kCcvTjKsH26e8UUbZQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="8164511"
Received: from yungchua-desk.itwn.intel.com ([10.227.8.136])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 05:49:58 -0800
From: Bard Liao <yung-chuan.liao@linux.intel.com>
To: linux-sound@vger.kernel.org,
	vkoul@kernel.org
Cc: vinod.koul@linaro.org,
	linux-kernel@vger.kernel.org,
	pierre-louis.bossart@linux.dev,
	peter.ujfalusi@linux.intel.com,
	bard.liao@intel.com
Subject: [PATCH v3 RESEND 3/5] soundwire: Select the correct runtime for lane allocation
Date: Mon, 14 Dec 2026 21:49:42 +0800
Message-ID: <20261214134944.166619-4-yung-chuan.liao@linux.intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214134944.166619-1-yung-chuan.liao@linux.intel.com>
References: <20261214134944.166619-1-yung-chuan.liao@linux.intel.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When multiple master runtimes exist on the same bus,
sdw_compute_bus_params() selects the first runtime for which an
additional lane is available. This can select an already running stream
instead of the stream being prepared.

Changing that runtime's port lanes accounts for its bandwidth again.
If preparing the new stream fails, restoring the bus parameters leaves
the active stream's lanes inconsistent with its bandwidth reservation.
Depreparing the active stream can then underflow the lane bandwidth and
leave lane 0 bandwidth reserved.

Pass the current stream and prepare context to sdw_compute_bus_params()
and restrict lane allocation to that stream's runtime during prepare.
Skip lane allocation during deprepare, when its bandwidth reservation
has already been released. Keep clock recomputation and the existing
group and port filtering unchanged.

Fixes: 7a30292ffa2a ("soundwire: generic_bandwidth_allocation: select data lane")
Cc: stable@vger.kernel.org
Signed-off-by: Bard Liao <yung-chuan.liao@linux.intel.com>
Reviewed-by: Péter Ujfalusi <peter.ujfalusi@linux.intel.com>
---
 .../soundwire/generic_bandwidth_allocation.c  | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/drivers/soundwire/generic_bandwidth_allocation.c b/drivers/soundwire/generic_bandwidth_allocation.c
index 1250fe21a3ff..e8e68dbe180b 100644
--- a/drivers/soundwire/generic_bandwidth_allocation.c
+++ b/drivers/soundwire/generic_bandwidth_allocation.c
@@ -536,8 +536,11 @@ static int get_manager_lane(struct sdw_bus *bus, struct sdw_master_runtime *m_rt
  * sdw_compute_bus_params: Compute bus parameters
  *
  * @bus: SDW Bus instance
+ * @stream: SoundWire stream being prepared or deprepared
+ * @prepare: True when preparing, false when depreparing
  */
-static int sdw_compute_bus_params(struct sdw_bus *bus)
+static int sdw_compute_bus_params(struct sdw_bus *bus,
+				  struct sdw_stream_runtime *stream, bool prepare)
 {
 	struct sdw_master_prop *mstr_prop = &bus->prop;
 	struct sdw_slave_prop *slave_prop;
@@ -580,6 +583,14 @@ static int sdw_compute_bus_params(struct sdw_bus *bus)
 			break;
 
 		list_for_each_entry(m_rt, &bus->m_rt_list, bus_node) {
+			/*
+			 * Select only the current stream's runtime. Check prepare
+			 * to avoid computing m_lane during deprepare, when the
+			 * stream's bandwidth reservation has already been released.
+			 */
+			if (m_rt->stream != stream || !prepare)
+				continue;
+
 			/*
 			 * Get the first s_rt that will be used to find the available lane that
 			 * can be used. No need to check all Peripherals because we can't use
@@ -627,8 +638,8 @@ static int sdw_compute_bus_params(struct sdw_bus *bus)
 			}
 		}
 		/*
-		 * Set Manager lanes. Configure the last m_rt in bus->m_rt_list only since
-		 * we don't want to touch other m_rts that are already working.
+		 * Set Manager lanes for the stream being prepared without changing
+		 * other runtimes that are already working.
 		 */
 		list_for_each_entry(m_p_rt, &m_rt->port_list, port_node) {
 			m_p_rt->lane = m_lane;
@@ -665,7 +676,7 @@ int sdw_compute_params(struct sdw_bus *bus, struct sdw_stream_runtime *stream,
 	int ret;
 
 	/* Computes clock frequency, frame shape and frame frequency */
-	ret = sdw_compute_bus_params(bus);
+	ret = sdw_compute_bus_params(bus, stream, prepare);
 	if (ret < 0)
 		return ret;
 
-- 
2.43.0

