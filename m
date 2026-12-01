Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796142500;
	b=woZV0bQfPz1/p1EpkuYFE0wyIpUEz63UndO860I3sUt5l4Rf0Uc5Ng9+pkA5RkTdaE1H
	 LHDmP4+KYkoE6K4ng+0sGSgmLIZW9oGZcivcGb02qis6DkVggtfubnicNAXBTXBPnTbvR
	 3AagThk8bfokhsyQpclJYj5ECD2DaV/AAxHs8LG2sVftbV39mer5NzOx/XaBk4G6tnvKf
	 ZFszci5GMaVUoOu4WgEMkwbJYx36gxiYDSQY+lRlysy42KTHSJOwP/cEiuH9/cdPiW9Pt
	 4JEBuJwaBncWIiV6ulAfGH47lZjYvsKo3CYiAoWRNFIWcM8S/CJMDZgLfHTRbZ8LXHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142500;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=lCxzQCnpVX92CHh98CcPHKSE44tc+nTxSmYpWxMjLsY=;
	b=s0MkgbCl7PsDtrCfS1dmqZ1FfMcUe/qN3a3cktK4tCukiX0ZFeUXsCSjNyYX2jbSE6Eh
	 8yx4BnFQIetFX13l6oWH14NkEqeOK976tLjgMkjaNIHO9EjcQpV5UNB4A5Fg3KNwh654Z
	 LZl+ZbqoIdOhb7KmW9zp0X9G4cIfydp92+cYz7dVP70YrP9t2XFr1jzKDvsCYMK/+YrZ/
	 CcA7cFOXgDfkVPDBnFdW9vXZ6zSikjCF0AXd6+r28wRsHARotO3yvPbjsRpb18pSXp/AJ
	 jiEMn6/S9zESrPv6bN0y2Iy8cCmDtXkFntshwtD3UhECdgCUarSqHB8PTrFYp0LZB4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FpDOqmMw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1082A606A332;
	Tue,  1 Dec 2026 16:28:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FpDOqmMw
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796142499;
	b=x4xNHopzCRAmCQhA4qXzSH/4s69eXBVyTYEbCjloMT/1wNCFtk1TOdHZBURL2/no7I2t
	 5QhSqSSxObBwHibTEleOtANfzznUXmpg1is8VwWfkLa058IP9cxZzePEvFk7ObC9lho3Y
	 pHXWPtq/cNHZh7WRp011sv2mx0dpGHIbLfNYDZEIzqoRtel9blNfeIHEwTFJnK4bkMnPz
	 wPiRqej4uaNFkhTYdyPAqngCNE38s4hmwEv0lH/OAySTa0ADf+pv3OtUDgFtE2ZhS/GD+
	 w9RyDPhFVfm1VdBlVI0h+KDBp7XM8KroNa8YTlDdpej/pSA9t3FIhHIPpu+MNoEbx5g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796142499;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=lCxzQCnpVX92CHh98CcPHKSE44tc+nTxSmYpWxMjLsY=;
	b=oJ2qlg9GvCxfeAmquGiLcRnXIEArCJU36EohTdFqR+GVWbCNErzmv6uZIYb+jRCAqLLE
	 LD3qPjwNT6RtrxVSsPaoV/oGfVh7roPc+u0ITUL/dSAtw5PzUKr/2dBCkacVQeKjJMdbo
	 Ry2c+ebsF4u2ESs15W5I7ZI/LveHrhHvRkep3jFyBTvugNTbP16AqS8T18RMXBqvxG61O
	 30BLS/YODrlzfnLGRJbTvLR52+12gi7HjvuFPgEhGFz/q3ABHxwx+AqCZIV71xyj9BuvV
	 C3J4oIJXrKSxz9nuynKfEcSoOy3u+T1Y5Ij+5i7RLHTIN2q4UeduGZrjfzjgLw42IxQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 561CE1F00893;
	Tue,  1 Dec 2026 16:28:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796142499;
	bh=lCxzQCnpVX92CHh98CcPHKSE44tc+nTxSmYpWxMjLsY=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=FpDOqmMwmlInxfRV5vTdA3SMHRUbqgmvf7r9rhlpZwMcZ+0x9Oc+3Ywl0DoYuXW3c
	 XTDYMB1C03b/qa/kOFgIMPSrXhFIHV452BuoDcT5b10to5i9lvL45UceKQA5IR4leB
	 Yl/XHcJaSK+t6mym9s+8oEjn6FIeUSPw/AqM2Pb0nlHNtmoUglv+BiyMhV9tmldCco
	 4NBhOpJ8v6Bc1+IguwAMMfeBZ/HlGwQT9CihS/YlrSH9zirrbtCuuShm6kOGXkHKzi
	 t1XAaF7rmLFlnE0SyY7qDvhw3eyTjvLAAbD0xcGFqlvaYR8a/glZZe+8USWv2ANmx6
	 RmIFZ6wvk+SVg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A36DE4EEA0;
	Tue,  1 Dec 2026 16:28:06 +0000 (UTC)
From: Birk Skyum via B4 Relay <devnull+birk.skyum.pm.me@kernel.org>
Subject: [PATCH 0/2] soundwire: qcom: Fix IRQ trigger and runtime PM
 teardown on controller rebind
Date: Tue, 01 Dec 2026 17:28:05 +0100
Message-Id: <20261201-qcom-soundwire-rebind-fixes-v1-0-6c31d05f15b3@pm.me>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCMBBG4auUWTvQRNTWq4iLJvmrI5jojFWh9
 O5GXX48eDMZVGC0b2ZSPMWk5Aq3aiieh3wCS6om3/qt863jeyxXtjLl9BIFK4LkxKO8YbzZ9es
 hdl0/Bk/1cFP8Qh0cjn/bFC6Ij++SluUD/oHrGH8AAAA=
X-Change-ID: 20261201-qcom-soundwire-rebind-fixes-5793ac889fb2
To: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>, 
 Bard Liao <yung-chuan.liao@linux.intel.com>, 
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Birk Skyum <birk.skyum@pm.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796142486; l=1125;
 i=birk.skyum@pm.me; s=20261201; h=from:subject:message-id;
 bh=NKXHVqAyWqT153s/90WdYfNv66upj2w/5pxBsu+Jbo4=;
 b=DAw+bxWmYCtmQzgAjXu/KuW1f0MX/naz30xqXYxmdd4zF7ChrUNMjOnAL1+WIG41fBza69+O8
 Rj8asVBhIKdDcH79gHd8U7VutyPymfjIuPQQ0bR7gJU8WciD/CNvASe
X-Developer-Key: i=birk.skyum@pm.me; a=ed25519;
 pk=larBsKApouuUWo4r/sm8B5rrJR9lnlpxuR0Cc29nYu8=
X-Endpoint-Received: by B4 Relay for birk.skyum@pm.me/20261201 with
 auth_id=1710
X-Original-From: Birk Skyum <birk.skyum@pm.me>
Reply-To: birk.skyum@pm.me

Two fixes for unbinding and rebinding Qualcomm SoundWire controllers
(for example when the audio DSP restarts after crash recovery, driver
reload, or hibernation on Snapdragon X1 laptops):

1. Stop forcing IRQF_TRIGGER_RISING when requesting the controller IRQ
   so level-triggered DT interrupts do not fail to remap on rebind.
2. Disable runtime PM and autosuspend in qcom_swrm_remove() and gate
   hclk release on runtime PM status so unbind does not double-disable
   hclk and rebind does not oops in swrm_runtime_resume().

Tested on a Lenovo Yoga Slim 7x (X1E80100) across ADSP reloads and
five consecutive hibernation cycles.

Signed-off-by: Birk Skyum <birk.skyum@pm.me>
---
Birk Skyum (2):
      soundwire: qcom: Take controller IRQ trigger type from DT
      soundwire: qcom: Balance runtime PM and hclk in remove

 drivers/soundwire/qcom.c | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)
---
base-commit: ef922b721a5e99348fc1f5801fdeb427ee14ee9f
change-id: 20261201-qcom-soundwire-rebind-fixes-5793ac889fb2

Best regards,
--  
Birk Skyum <birk.skyum@pm.me>


