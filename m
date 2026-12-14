Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256195;
	b=zwv9UvD4g8SgLDAoz/q3CNXDQCEe7D4jMfgaHyI6nL37C9CAcT+Hci4y/1H1VApDVla5
	 P7NqJ1tJTvEEac0rRDmMBd7h8ydH4U9bvVDVFmM4hV910BWofYkbE9At6w7dUZ0esnx/L
	 AN0PGP16YRxxz9jm548l3eu2JmI1jgKxdCS7IdD7ALLPNyDa18gSCByCmaK4/bzXmLbGn
	 RKxGfP/6ezGr8JcC7Lr4o/PVCCx1F93Kr0BGBzULNY7ENecB8hTYqs1qrJOp0PFyH9sQa
	 G9PWG7fspDf0A9BirUfuyfoMvUQLi+8M9sncvuM6s5i3Kc7kEnEGc6pEjN6EgUcLhSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256195;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=w2AgQqIzYF7NnZUjpNhZ6K0jL+l/BJ9VCVM6D1g/DuI=;
	b=ItRdsxiqhm+nL9SHR/+CuKev4o9JYK7T0xojvt9mhBhIJuM9xCyTThvw4NB4yNf8BA5E
	 acVkZ2215gvP6D3H2WM1Se0dcBe0UDDImikg+d6JRdckSZng5pLcF68Jm2E3A4DlVjWL7
	 Am3h9JGo36GCExqHAlEO/FBawivieY3j2x7ejJVBMyXHstaYKoAcyVsTLD6ATjAb/DaNv
	 Pwv9cqlE+35QkptwYGEZi642vtwQhRkHwO+muZzRevC0LpBzbA8pqXo28WwOQ7AHVCFQX
	 s3FA4cM2SPyZ5a9LSQf/R65JUEysswBOhauA5kuc/RRG+GG8LxqlwUHWgPQ5LVnejmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XN0fXb2E;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D778606A31D;
	Mon, 14 Dec 2026 13:49:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D778606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XN0fXb2E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797256195; x=1828792195;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=w2AgQqIzYF7NnZUjpNhZ6K0jL+l/BJ9VCVM6D1g/DuI=;
  b=XN0fXb2E6z7IFPAyuPTfG+5S0Vi29/8GPfME+05zsA1kRefP+cCgCtqB
   HzdD7ndD0bilVLiqJ+CTK0qGdpiw414HLlyPd+yWeZNbdtHcVmVUs+B3y
   Oxcnuv7qdR/oXDH2dmxK9jwL8/1BIdwOQRHEmYGqhJ39ft/JYnulukkp3
   yJkfIFhEv8hVYwLjVZbRls99RFrJzQOMBp5zitxsUmB5i+TDAE8TC0Nyb
   FehmHlNUzBXU/sMXwZKsjnyer4QtlhAQSJcZ4Rn3FWztsZH+duEg0UWny
   dNXdqmJDGeAIKGlX/vf2ZteHovd0bCtePvXWWF36pMtFOisvdYLOcutQB
   g==;
X-CSE-ConnectionGUID: UvAH0qGESpqZtP79suPzFA==
X-CSE-MsgGUID: JRU7FrEHTi6ZJ+vnsGac6w==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6278218"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6278218"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 05:49:55 -0800
X-CSE-ConnectionGUID: bEhfI0KrSwKEbtMmNdSeew==
X-CSE-MsgGUID: eg/FeFZCRvubgXAoIVEB8A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="8164477"
Received: from yungchua-desk.itwn.intel.com ([10.227.8.136])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 05:49:53 -0800
From: Bard Liao <yung-chuan.liao@linux.intel.com>
To: linux-sound@vger.kernel.org,
	vkoul@kernel.org
Cc: vinod.koul@linaro.org,
	linux-kernel@vger.kernel.org,
	pierre-louis.bossart@linux.dev,
	peter.ujfalusi@linux.intel.com,
	bard.liao@intel.com
Subject: [PATCH v3 RESEND 0/5] soundwire: Fix bandwidth leak in multi-link aggregation failure
Date: Mon, 14 Dec 2026 21:49:39 +0800
Message-ID: <20261214134944.166619-1-yung-chuan.liao@linux.intel.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The existing code only copies the params from the first link to the
bus params, but it doesn't copy the bandwidth from the other links.
This can lead to a bandwidth leak when multi-link aggregation fails.
Fix this by saving a snapshot of each bus's parameters before making
any modifications.

Tested-by: HyeongJun An <sammiee5311@gmail.com>

Changes in v3:
- Add Fixes and Cc stable tags to "Select the correct runtime for lane
  allocation".
- Fix bandwidth leak in multi-link aggregation failure:
  - Reset the lanes of the stream in the rollback path so they match
    the restored lane_used_bandwidth. This is skipped when the
    parameters were not updated.
  - Keep curr_bank and next_bank when restoring the snapshot, as the
    register bank may already have been switched when the failure
    happens.
  - Update the commit message accordingly.

Changes in v2:
- Fix lane and rate group handling in the generic bandwidth allocation
  that the rollback depends on:
  - Pass the prepare/deprepare context to compute_params().
  - Select the runtime of the stream being prepared for lane allocation
    instead of the first runtime on the bus, which could be an already
    running stream.
  - Include the current stream in the group and port computation when
    it is prepared again from the DEPREPARED state.
- Reset the lane of the stream being prepared to 0 when no multi-lane
  is selected, so the lane assignment matches the restored
  lane_used_bandwidth.

Bard Liao (4):
  soundwire: move lane bandwidth into bus params
  soundwire: Pass prepare context to parameter computation
  soundwire: Select the correct runtime for lane allocation
  soundwire: Include the current stream when preparing again

David Lin (1):
  soundwire: stream: Fix bandwidth leak in multi-link aggregation
    failure

 drivers/soundwire/amd_manager.c               |  3 +-
 drivers/soundwire/bus.h                       |  3 +
 .../soundwire/generic_bandwidth_allocation.c  | 81 ++++++++++++++-----
 drivers/soundwire/qcom.c                      |  3 +-
 drivers/soundwire/stream.c                    | 48 +++++++++--
 include/linux/soundwire/sdw.h                 | 13 +--
 6 files changed, 115 insertions(+), 36 deletions(-)

-- 
2.43.0

