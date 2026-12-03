Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796283757;
	b=EpF/TCSRXNjFOOIFW8xmjXJgZsMa7H9LoAIoaza/nwfr6CuraL/jipG8cL3j7gfBPlA0
	 7XhBdAVXd04hIQbTCqJehitzdtvaKX7pvoroCbxS3NMgsbC2iwvw548UZ4M2UpwW268Ix
	 5M/JX36hwMulG2YIsVqNlr0zGXW64ZzCRZCNWHJ6cfsQSHeW+5bQp0jdbm0Uj5WCH/NPy
	 GQ06zCVZN1ut4kk6pxVG3MUTcWw/4GNCKSKkhAfgEhjBecXBiEEZvBCgG5mWLq53HGgPt
	 lTbcMnPfKpEHND13sU+rrqdAXDEniu5zu8tbqKBGykzyeIgHHh5hrlX6wyfBya/1X1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796283757;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=E0+6JlbQOS+MDZQ83+lFNUuGiRWLS661A6nmCkuXl/E=;
	b=FJqb1k70ROst6HhF66R7Up7aCRcfOyRUSS5BERxOs4+rMHmDPBVff9MdqfXQ4J8+BzRL
	 7sI7DEvboE0zHBwUGSQ+Pdm1X378OMF/JZj2F05XQ5xjCx7TXUVp90eY7S+SdANXlR9t+
	 XnLCpkwyS2hGKv8TwtaliBdggdWeKe5HEi4OTLTefOLspon5XEAdvfK+qGWHlcFOtvdEc
	 kaWrpUUaIC4KAdBaOPWi+0pncSQaQsiSzHj+2YYTuZAJ/i3s952tSGEvKFjnu/r9ku7UQ
	 JGOuDfcBXbfv3lff6xryH58fZLbSuUvqNC44okcyoLRDk7HjXKj5KjgFJN9Rog1Y5yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PZVp576q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ani9YhkG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83BBB606A32D
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 07:42:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83BBB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PZVp576q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ani9YhkG
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36k4pw3120563
	for <linux-sound@vger.kernel.org>; Thu, 3 Dec 2026 07:42:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	E0+6JlbQOS+MDZQ83+lFNUuGiRWLS661A6nmCkuXl/E=; b=PZVp576q5y4tRxni
	jTAfmQSXnv7/jr53/8yjaXkmpytubK9Vv8o4rlG6YQVBQ4ge9qJTFzxl9fjAkBQc
	rZaVkkRdPrHU4CaPxrf2csSOpGOJRqWoyZgncg2NdQdmMQyZsjELFb1Uttb1eWBZ
	JGNF5Sl62WjGhvZXSl9PNttX3revxxupA88oN0y1t7d74w7fNE7oKMXv41ZwYC9p
	Q0z6wa7+guo6MNC11kiNuii+hjYIgm756KCH72IVlknWe0d0FYXe+yY4PvLSEmK8
	qMUl4k78ZFELVIpmYmIi5PU5INE0dRIP27PS5MNk8YvDiJGhLGeMzP6yQvKMon3E
	y3CaFg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahwjvpuy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 07:42:36 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8a05a4396d2so11478930b3a.0
        for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 23:42:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796283756; x=1796888556; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E0+6JlbQOS+MDZQ83+lFNUuGiRWLS661A6nmCkuXl/E=;
        b=Ani9YhkGdHoEGsQRzNc3Am2PFvDOymhaufR9oXz4cU/7CoqmkXNucmx5dRIFrDFa83
         EJU3ekahCCpUj4pg6Fz5EWx4XZKHM/PfJ6c6YekFWwgbK9LXyoEo7uqqiJn7fDS0OJPh
         Kg8RnKm/p9GO8hBFKgSUh8T9ujAVFXQc/+T7z9a8Apr0hIRk83fxFpLpySQnmHIZz+1r
         bKsFfyTxQEZO2L6cYNqgwms9wTdTw6hnJsd+MLwJ9AV5fPNSTz1Ilf4DAtew3tWcgT6R
         n2lCdDDUx/dKs5tSGGzWK3xreIcK4dAno3H+Nzr6wNmV4oNkQEA9e1i2k1611ry5MtlC
         5u/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796283756; x=1796888556;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E0+6JlbQOS+MDZQ83+lFNUuGiRWLS661A6nmCkuXl/E=;
        b=wEbC9geSxYctPxEQn47qANiPct49V34lx96RSlR1ymC5HeHK+xPKVABwwt89ApRRGf
         gel8HGXyyA3bk824vObIy9n0iovnQ2xbOT5RUIzSH4CAKF2mU7GwYJNLcPAANeu78y5c
         /Ivy7iQmSKf7b+o0txN4bIB2+Rzdw+0SBK/mdZec2HxDDmDaWv1SkFGGvGTRwxpn5FN3
         yh0Fu69FyYfqAVQBlqYtmWX0v2awVUdxlOT9k6WAYpAxkA4eGQK5SRLT/CzGJbi1abN+
         EjhzOIdmZSQ71EjkWL7Tygcl4sTYThNv6T0EDYz/web76/xGskqf4Q4T3r7jKx/zqUT1
         em9Q==
X-Forwarded-Encrypted: i=1; AL+hErHj/3tEYvMKv8tf/EDoRTZ3P+Ki7hOhCOkIg6wql988QJtw8G1YPon1wYxZVOHw6Di0Do/gdt8bNqs08w==@vger.kernel.org
X-Gm-Message-State: APuU4Z/JAO+9aqU8lBGarPKJTE/9a2i7Lky1A2/iCyzEDiviVW4llVHa
	CZvMllZptThjJ4p2R0pR9UZVXt1+F1OfS9k/9+SgbFmFMVK+bWxAtsksXD1roGjcM+zzY3zuSEN
	iiZDn601UfnMDimz658Nmi5G2F9vMPVzNU8o43qsRs6D96q7ak23seJRPJN0IRTBF+w==
X-Gm-Gg: AZFdTZfUQ4Rg1LocqnpfTYVg3DY/+OwttBrGIWc6WFt2wz+8/YjA6zRHmAV8+c7II7c
	pGFMuUOYUHHfg+6C+Bh7T44K3clkViFVEjKtDdF71ObkCpL1r1j79FhOX9APAqJpOri0JY03MC/
	EQiVjS7E9uPlWOYCfuSzH3n8UOSXVf9Rw+28/jNriYaKs12I1zfNyHQ7GEyS1ZGHR8jdQadYGbD
	458b/ivG/enWLmDBAoSgGf4WY/Oyqd08R9HPBJ2R31FjfEzY5LZL9TO2Do+VVPpOYH0GOmG5vgf
	wFMxP3ybTWpKkNFstxNQYSA88lPH6Vj/lQAmv3iwKOfhAaQjlrz/0EMtpzX+yVZ3szNpQ+XIA4U
	0+b9jTzr0gtMgoJu9h0le/A0UMTSsre9tVJZuizyh9BAlBYNA/25ZKiQhEgvDISKnhGR9Zct61t
	1A
X-Received: by 2002:a05:6a00:4109:b0:8b6:54c2:a760 with SMTP id d2e1a72fcca58-8c87bcbdd7amr42736545b3a.13.1796283755898;
        Wed, 02 Dec 2026 23:42:35 -0800 (PST)
X-Received: by 2002:a05:6a00:4109:b0:8b6:54c2:a760 with SMTP id d2e1a72fcca58-8c87bcbdd7amr42736529b3a.13.1796283755395;
        Wed, 02 Dec 2026 23:42:35 -0800 (PST)
Received: from hu-nandam-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45756sm23357959b3a.27.2026.12.02.23.42.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:42:35 -0800 (PST)
From: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 13:11:06 +0530
Subject: [PATCH 4/4] soundwire: qcom: reconcile a retained peripheral after
 controller re-probe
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
Message-Id: <20261203-ak-gt-soundwire-qcom-mmrole-rework-v1-4-046ce68c8b0e@oss.qualcomm.com>
References: <20261203-ak-gt-soundwire-qcom-mmrole-rework-v1-0-046ce68c8b0e@oss.qualcomm.com>
In-Reply-To: <20261203-ak-gt-soundwire-qcom-mmrole-rework-v1-0-046ce68c8b0e@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>
X-Mailer: b4 0.15.0
X-Proofpoint-ORIG-GUID: TR91LLy0S9u_9vYo0-RRX2Xaeh5HTg2R
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzMCBTYWx0ZWRfX2oPxzalMR8X8
 Ue3ef1YnTHrwh9ya9fiG3H4vSqnU+JZNV1n9qdAvSBI7Gv1sdUtfZqVT2gGiuUhbM8sOv1VNw4A
 ZhDm8mTTKruaaHO3xIlnWvFsBs6nU+c=
X-Proofpoint-GUID: TR91LLy0S9u_9vYo0-RRX2Xaeh5HTg2R
X-Authority-Analysis: v=2.4 cv=JLuuIMKb c=1 sm=1 tr=0 ts=6b111d6c cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=Cij_wgMHZUE48VMmQUcA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzMCBTYWx0ZWRfXwekXMX6h8a38
 XzczZR/QqTRnJkm+IY0JNwxNG+il0I2MolSYkOz7azn5MZC6Qe+ISr1zLszgEKI9k09sqXsqzhz
 2PkP9q3e6H5iaM41J565EOnX9Mqq+IPBSEpV0Egx0PPakchzgVzbxJk9aRyS5hLm5SyB+Q5POfn
 tfZ9K7xOdQJkbd5O5N+kXBVEC5osEdOemVoxBLEZACvHEX7WAEjcnmyYD51CyrfNGTx9mjOWeP4
 y5l2sROJcCm3cIiB+0gYO6sWPHg/ewOC5in8U9rDS2FVR0xXUPS7vklvlI2a5AeaifGaM/ZvkI+
 DOCpGlECZNb0g/4e5RSw0KM91WVvN8CjpjtAHWYnKAaLJjRF4FcDdpDGD2bBjoOXNNvfWjsHFqF
 3gZ8lAS4nhswXe9lHLQo1uufBtqAM1j/OyiaRyMi0VTpDQUUBAHl75+NJrPpssGSb7otF244vkJ
 ryZKIOCLL3IEqEzuSsg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 phishscore=0 clxscore=1015
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030030

Normal SoundWire enumeration binds a peripheral through an attach
transition: the peripheral asserts an attach interrupt, and the
controller assigns it a device number and binds it. A peripheral
that keeps its previously assigned device number across a
controller unbind/rebind, because it stayed attached throughout,
never generates that transition, so it is left unbound even though
it is physically present.

During an ADSP restart, the controller can reprobe while the
peripheral remains attached with its previous device number.
Because there is no new attach transition, normal enumeration
leaves it unbound.

After the bounded enumeration wait in probe(), check each attached
device-number slot's SCP DevID for a uniquely matching unbound
slave, and bind it through the same device-number/status path the
attach interrupt uses. An already-bound peripheral is left
unchanged.

Disable the status interrupt while reconciling the slot state,
since this reads and can update the same slot-status state the
threaded status interrupt handler writes.

This applies to the default and primary roles, the only roles that
register a bus and reach this point in probe(); the dependent role
returns earlier and never reaches it.

Co-developed-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
---
 drivers/soundwire/qcom.c | 71 ++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 71 insertions(+)

diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index b1656412ffab..95d3e4ecd2a9 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -772,6 +772,73 @@ static int qcom_swrm_enumerate(struct sdw_bus *bus)
 	return 0;
 }
 
+/* Caller must disable the status IRQ while updating slot state. */
+static void swrm_reconcile_slaves(struct qcom_swrm_ctrl *ctrl)
+{
+	struct sdw_bus *bus = &ctrl->bus;
+	u32 slv_status_raw = 0;
+	int i;
+
+	ctrl->reg_read(ctrl, SWRM_MCP_SLV_STATUS, &slv_status_raw);
+
+	for (i = 1; i <= SDW_MAX_DEVICES; i++) {
+		u32 slot_status = (slv_status_raw >> (i * SWRM_MCP_SLV_STATUS_SZ)) &
+				  SWRM_MCP_SLV_STATUS_MASK;
+		u8 buf[SDW_NUM_DEV_ID_REGISTERS] = {0};
+		struct sdw_slave *slave, *match = NULL;
+		struct sdw_slave_id id;
+		int nmatch = 0, n, all_ok = 1;
+		u32 recheck_raw = 0, recheck_slot;
+		u64 addr;
+
+		if (slot_status != SDW_SLAVE_ATTACHED)
+			continue;
+
+		mutex_lock(&bus->msg_lock);
+		for (n = 0; n < SDW_NUM_DEV_ID_REGISTERS; n++) {
+			if (qcom_swrm_cmd_fifo_rd_cmd(ctrl, i, SDW_SCP_DEVID_0 + n,
+						      1, &buf[n]) != SDW_CMD_OK)
+				all_ok = 0;
+		}
+		mutex_unlock(&bus->msg_lock);
+		if (!all_ok)
+			continue;
+
+		/* Match the DevID byte order used by the generic enumerator. */
+		addr = buf[5] | (buf[4] << 8) | (buf[3] << 16) |
+		       ((u64)buf[2] << 24) | ((u64)buf[1] << 32) |
+		       ((u64)buf[0] << 40);
+		sdw_extract_slave_id(bus, addr, &id);
+
+		/* Reconcile only a unique DevID match. */
+		list_for_each_entry(slave, &bus->slaves, node) {
+			if (sdw_compare_devid(slave, id) != 0)
+				continue;
+			nmatch++;
+			if (!match)
+				match = slave;
+		}
+		if (nmatch != 1)
+			continue;
+
+		if (!(match->dev_num == 0 && match->status == SDW_SLAVE_UNATTACHED))
+			continue;
+
+		/* Re-check the slot after the SCP reads. */
+		ctrl->reg_read(ctrl, SWRM_MCP_SLV_STATUS, &recheck_raw);
+		recheck_slot = (recheck_raw >> (i * SWRM_MCP_SLV_STATUS_SZ)) &
+			       SWRM_MCP_SLV_STATUS_MASK;
+		if (recheck_slot != SDW_SLAVE_ATTACHED ||
+		    match->dev_num != 0 ||
+		    match->status != SDW_SLAVE_UNATTACHED)
+			continue;
+
+		qcom_swrm_set_slave_dev_num(bus, match, i);
+		qcom_swrm_get_device_status(ctrl);
+		sdw_handle_slave_status(&ctrl->bus, ctrl->status);
+	}
+}
+
 static irqreturn_t qcom_swrm_wake_irq_handler(int irq, void *dev_id)
 {
 	struct qcom_swrm_ctrl *ctrl = dev_id;
@@ -2015,6 +2082,10 @@ static int qcom_swrm_probe(struct platform_device *pdev)
 
 	wait_for_completion_timeout(&ctrl->enumeration,
 				    msecs_to_jiffies(TIMEOUT_MS));
+	/* Serialize reconciliation with the status handler. */
+	disable_irq(ctrl->irq);
+	swrm_reconcile_slaves(ctrl);
+	enable_irq(ctrl->irq);
 	ret = qcom_swrm_register_dais(ctrl);
 	if (ret)
 		goto err_master_add;

-- 
2.34.1

