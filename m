Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796142496;
	b=cH6Wq5XYpYcu2QRGI7ErKcWy+MjMusJ4orlTIeOEcnyhTfuK8QbK/u43DbyQ5miwiDhQ
	 J2i7PGjAjaQxlbwFcjk2fnVwL3fTpOn8TeAhCLBZeQ+YsZZBnyuLihF4qzmCzvONjU3HP
	 2rRVKWqHBn3ImJxd8GIMlTte++0Yq2mwIrl8ExBSWexnm3bBmBg66dmc6DgZgM/JMuXeN
	 uCmZb9yvV0iAybDo14JArWecipdfd8svf9WBfEQGZ0Fv+lSxVxC8v/xTE6dmkBBj3roek
	 7dD1Iw2OXuRtHcFbifLhlHe6xeJhlhIjNk+x78/8hVt5VQSs0nvnSNuOKaCWKVc2dmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142496;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5wPI1WZ3tm5KwmXU1/2TgFGE7610DBUYIhsEx1ThI+Y=;
	b=VfWigTsdd+qZi88NBONbmuYJOu7oBWjhxdG2CIr9sf+Xm1OZ7WC+n8Zm4QKFtgO5kNfw
	 yLrd1Hxk3iLZv3ON/oM9H6Jw/b8GHe5kZoW1CxkoNNy3Ea582i1z1sPkjzi+6VMqqkaxV
	 2m+GKr7cIxMD/foUeFAR0QGXxAgN/Gi3FOfGqYtbUXF8z9p9oJjct6q1ll0L77IWiPPpN
	 CRD3HBziUjDVojLIo+PkjA6cf/AjPDflFGDXC46ialKztPvX80Q9uM9yZsDS6AIAYsQgA
	 kHAqz7qJJrtfDmj8XVlNtyrXPIbwLa86B2ZBhmrlBTbSAD+nRiC5ZbBz65OJkffNC7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oFJFQWkF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF806606A68D;
	Tue,  1 Dec 2026 16:28:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oFJFQWkF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796142495;
	b=VPIG1NfagK3I01LFGLrFBWrzL4Rt7oeb5wUe///C6jxF3k8IZ17zgzgHkHAGfcHhym/z
	 Ro/O9hN3+SpsvY6d3BdzWguFVhjnv1hxHUutbEBkk9VWcI/EdpRcc09m9/oxfcTnhWEjj
	 CmJ0vI1/X0gd86OsVHqXoFZPZtsJHRsByV4IiWJof0+x+76405zW2talI2Xzxu6UoOClz
	 xgpDRtYazqpdjKx5Y1e9NbbSaVACISaXgLEDMFtKh8SSuCBuz+WLftvhtbkwv/ZFsuOnl
	 2Y5usVfU2hvL2DLAVx2Wd0NoIWhNBVuiMpKP3pW24Dm/gq4b/Vv1WxM4E2HfFVwb+1g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796142495;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5wPI1WZ3tm5KwmXU1/2TgFGE7610DBUYIhsEx1ThI+Y=;
	b=l9kIUwdBBGgLOfKPf2yqxfh+ZseVhrxmLj3NSE3dUzN6m4cbLPGT9vHnGgHJQnLwDg6T
	 Q92lH1V+9r25JPFwI7n/tK+jRnxW3RQiDageUHkCBN7jhdir3+NTo3pzTNmJYq9dl4vB6
	 rWXqE3BpCJPhszlu7rRoEtve2LIHanpEZPBBo0aC/Q/U79FPhTv1R6iLH/ptFTLQtpM+j
	 75GKrKl2Kx4v5cb1A2m/6CIG0LQqJ3/fusDkJ+0n1iL1nAAYcRSwgpyguUR1xIbJDqKCe
	 XSAuK8v4bhmguIxTr934/SnsAVOUs2knPhtiXmn80e3yjxZPVcsMULzadSw762crr9Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 577251F00899;
	Tue,  1 Dec 2026 16:28:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796142495;
	bh=5wPI1WZ3tm5KwmXU1/2TgFGE7610DBUYIhsEx1ThI+Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=oFJFQWkFksGrMWBthmHOBPw49dmlgGwj0x9Y0FVJVwYOy4sczdEFhoIIyYvSqC8Nx
	 qBizo3+aPZhbFNvggsYENSVSI/J2hJgvueyljPkbX9kbcqBjZAyA2BJlLRMXz8/UPQ
	 xGq95pqInLA/a0YWEvU4lHDf76jIrTz6Ze8cAs+UDwH+0AVKYG9K+bdoIy/ayY7jb+
	 RJa03VnH6cp0KETX58ffysphdlYCT9Y9R2d7iMkaoQD/5lFbJ1lnfE4kG7IZfX6eFn
	 3icdM8hx3Xor83W4o6yELo8/8WCeGJZy/AyP0VqJPcLbqfQ1TRYsM6QIZFlNMtXFJo
	 k8ZU0POsQ4rSQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CC6014EE9E;
	Tue,  1 Dec 2026 16:28:06 +0000 (UTC)
From: Birk Skyum via B4 Relay <devnull+birk.skyum.pm.me@kernel.org>
Date: Tue, 01 Dec 2026 17:28:06 +0100
Subject: [PATCH 1/2] soundwire: qcom: Take controller IRQ trigger type from
 DT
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
Message-Id: <20261201-qcom-soundwire-rebind-fixes-v1-1-6c31d05f15b3@pm.me>
References: <20261201-qcom-soundwire-rebind-fixes-v1-0-6c31d05f15b3@pm.me>
In-Reply-To: <20261201-qcom-soundwire-rebind-fixes-v1-0-6c31d05f15b3@pm.me>
To: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>, 
 Bard Liao <yung-chuan.liao@linux.intel.com>, 
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Birk Skyum <birk.skyum@pm.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796142486; l=1768;
 i=birk.skyum@pm.me; s=20261201; h=from:subject:message-id;
 bh=LF/5JeV7oEDqa5gLkZ7Ct6nNFm7G7vCpCWMLeyysW8A=;
 b=DKpE96JznzTbSGUQdXcUzkl5kB4k4CxP2bBTD17+a6o3V7mz7JWL4+lzuHdy/raDN9Nn6dbo8
 IqQjL9173l7AGVZvDefdkaKZ6/ErpFvwyRfCnr3CMtnHchgJ8+Qz3+a
X-Developer-Key: i=birk.skyum@pm.me; a=ed25519;
 pk=larBsKApouuUWo4r/sm8B5rrJR9lnlpxuR0Cc29nYu8=
X-Endpoint-Received: by B4 Relay for birk.skyum@pm.me/20261201 with
 auth_id=1710
X-Original-From: Birk Skyum <birk.skyum@pm.me>
Reply-To: birk.skyum@pm.me
Content-Transfer-Encoding: 7bit

From: Birk Skyum <birk.skyum@pm.me>

The controller interrupt is requested with IRQF_TRIGGER_RISING even
though every Qualcomm device tree declares it IRQ_TYPE_LEVEL_HIGH. That
request changes the IRQ mapping's trigger type to edge, and it stays
that way after the driver unbinds. The next probe asks for the device
tree's level type, irq_create_fwspec_mapping() refuses with "type
mismatch", of_irq_get() returns 0, and probe fails with -EINVAL,
leaving the sound card gone until reboot.

On a Lenovo Yoga Slim 7x (X1E80100), this triggers whenever the audio
DSP driver reloads (for example after crash recovery or resuming from
hibernation), which unbinds and rebinds the LPASS SoundWire controllers.
Drop the hardcoded IRQF_TRIGGER_RISING flag so the trigger type comes
from firmware.

Fixes: 02efb49aa805 ("soundwire: qcom: add support for SoundWire controller")
Signed-off-by: Birk Skyum <birk.skyum@pm.me>
---
 drivers/soundwire/qcom.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index 6e0c5fb10..6dde94e42 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -1713,9 +1713,13 @@ static int qcom_swrm_probe(struct platform_device *pdev)
 	ctrl->reg_read(ctrl, SWRM_COMP_HW_VERSION, &ctrl->version);
 	qcom_swrm_set_ee_register_layout(ctrl, data);
 
+	/*
+	 * Take the trigger type from the device tree. Forcing a rising edge
+	 * changes the mapping of a level interrupt, and the next probe after
+	 * an unbind then fails to map it ("type mismatch") and gets IRQ 0.
+	 */
 	ret = devm_request_threaded_irq(dev, ctrl->irq, NULL,
 					qcom_swrm_irq_handler,
-					IRQF_TRIGGER_RISING |
 					IRQF_ONESHOT,
 					"soundwire", ctrl);
 	if (ret) {

-- 
2.56.0


