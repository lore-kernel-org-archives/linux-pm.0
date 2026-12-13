Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797172325;
	b=w3bgeJhUF3I74aANLDMmz8vGJRgZry51+PNq1BVg05DD9y4QZiDavsGs9+XoetqJFw5/
	 pO9ux0h6Lo08zxZj2o1Rj1rxcwD3O1+qlX4SyC4Djz1bY6QO6OP9YViZHU6us2dGB+/Pc
	 3bMcVGs1tVhFzSV/IPQbeiX3t0y/z/XhRxvDqIQZKg+7CGc1imJZj/kxF+Ceg6TSp1TXI
	 I+UqlcCvLxS5TZRq/lBJBJz2B4EawYWTk+umBLNDzJ1NaY2xgVoT5J7U+R3pCSpmJ+xcy
	 bMyeXVKP6iYU1Ur1FnQBM5F2B8qE/J28wgEH1UKSyV3QpdAmylWemTrU0Rrrq54LbOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797172325;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1Q6RWyYNtAzL1y94CqfSLOenR9DbB5XeRL00MOSv0d0=;
	b=cMXEPbJXGsmEWrUNJp2/eZ4jVeUaV87mf1ytj5epyKOnI1WOTVnAmSXA5GFc4h/KwLkB
	 wxNWwakrSDM0G6qOnTAtuVvkMYg09TCjVCiy/DvNFwvgNwPltaNXSqcDQHM5rAYmNVgoz
	 XqG7kaCiB6fliZliq0p3w0JNw8rkAFGAjToK4vDaJzH0dkVbi+ebkJF2fSrgRVVR8Fx5O
	 Cpn18Pm3aWbyyvAPyVzs431KNNivCOMIyCfhC8RzCbFbQWQfQrVQFgebginFV+UqbmsIh
	 eTDxIjePf9URkAuMeHEtPXI/U++AgyqnZNqYVxkT0YuTlh3FErUp6j5QqgYDxqKVtcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g0b+uXeg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VddDBozv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B188A606A32C
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 14:32:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B188A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g0b+uXeg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VddDBozv
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCKYZRN1124192
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 14:32:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=1Q6RWyYNtAzL1y94CqfSLO
	enR9DbB5XeRL00MOSv0d0=; b=g0b+uXeg7zqLwIUTY61H44doBY82t0YMjgWw5E
	T+jsiCk4A1QpTRwUYkBHP5Iqm58cmmfU6QqJBmanAG5juV4oO/D3vKS+LJ4iTxq7
	gHINsNmKLX1YvGY/Vw4rsyUmEw8oGCUncf8tmKFoAO8ELZu672b8C8TGOMgex/O4
	zIGRlDzeoxL9pdp+B6197w6DXZO3/HHShYExf1XL3wU93sEIYa/58WGBwqv4bqq7
	QD8E/Rix8BRSjv3mGuXhug0Ab0rnnaliNuXVYM8Ig99XZIuORR2irLTOxMIujHNq
	vQbwSnKHipXLrUFf/cJxJc88k9SP1KV65istwYjYWjv6BaDA==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfhaw54-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 14:32:03 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b6202bd4a2so3890360c88.0
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 06:32:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797172322; x=1797777122; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Q6RWyYNtAzL1y94CqfSLOenR9DbB5XeRL00MOSv0d0=;
        b=VddDBozvHZsShW+Bp+j2wrJuh/t/DW0Wac7TcPLUTZPETnck5udfHRaR4VpoDYljnG
         Viyar/eLvg2n6PEonDagSyAHghe0D3NmVRItu/pIjH+1bt6j3nQ35eUubUQyOh/2sVMs
         znf9qyuaVTLasIpAKgHc4emcmnYiRp7/VAaXy/Qc1PmomdcqVfcBR5Fs5Oq3mKyVTqcg
         9UPZPTNf4jbfZEG/yoyvz7gw1fExXGhbm9pBRM8O1Z+T5/ctuNOOzdvc4EmhkEbF6Kdm
         vInMfbWh4hx3i8iB+joMIwvdCpARqnbZnTFxknd9SP8moUOM2zMmZ3gPeG6u50jHgFVE
         6DDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797172322; x=1797777122;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1Q6RWyYNtAzL1y94CqfSLOenR9DbB5XeRL00MOSv0d0=;
        b=NF+ODUjnwhNfzk2PYLRkIAU8pXaKigFxmpvBHH7VyK6YgluRgUBe0bdgKLvQ40sLV9
         nIAu+mWjs7B8ePriHL5eu+HjYqkIqxZrYPcLM3vySwMRbNjQf9GZ+0Z3xyyoyOadhW1c
         aQv1h/gDNZn5NWc1xPDwNsBTnhmiesw3cDpCBCq6pkcIEwh1Jvkt7nyn+bCOrXAXlzf2
         J68lNovSpXmAdgoVtmIaBP9obmE1c/blkTSrw5JnCrrNejLBQxFT8qABdihYc3LiwoSf
         zC7ua/3vb1PkgtW2mMUiCLe2TcIhBRr5q5iyRShVXeLIvY19uM/vnttwBu6yRY68CZR8
         XkrQ==
X-Forwarded-Encrypted: i=1; AL+hErHTU5MdS0A/boG8JG0eO9cJunWhjx0V5o02+TNZID3T8YLSWLCua40EVGG8HzAT2V76X77CNvwZkg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+WvwiuXueqYqfQwrMhmDyOTbKLLritRJpExSS2KWPVxQwr2YVr
	Bx+mVhzU+OdAsbCYLu8Lu81ix4PXye91EhsNI5Pcq7FilBMaOJxeQzvwZv5JT/6sufuok4qWov7
	m3LFd9idIYK9j5tKh2QiA8xgro++5sVICzcKZNlqDAEhlMxT68va6GtpKZkMfRQ==
X-Gm-Gg: AZFdTZc4EYO4lylqRzI+3A5Byd7QRi7Bh+E5KoTV9Zqd3HvsQk/M5uHb0oMn55x1NMM
	4+xz7fBhXd3o6CCbprGTDl3V6i9+RDLK+nH+yPCO7ynCV31k3bcAKZA6HI0eBLevDcA8I7llfEA
	FVP+QLoCzNS3AAJisX8x12tZXn72l+w2jfxXqwBjenqope1lCXtnTiQt/CfDqD0oOqxqMsbedBM
	6sLj3SGxKKzrF7OgSpfIYmhJ3ehACOYoMz0e22l3M2rTq2flFY2YyXULXzkzr7J2lj3hPYXbpB4
	7+FUk8Xz5thI/1v2bducn+F8gmwDrW/rxwZI+EAxvB3Z/70fc2gfse5lWD1yjKDMGYmQ2jF4e1a
	ItlPvnzjLKUNIlkQHSFrKa1x5AGo6QcyFOIRy3gO9pZd4BE5JdBZjsG04YJ1T6HTk2cTWazh6ZP
	av7zKD1kqv4qjxT3m5IxezMFJuMA97sc9MPQIQXIR+lVE=
X-Received: by 2002:a05:7022:b141:20b0:1b6:29be:c104 with SMTP id a92af1059eb24-1b629bec7aamr2288210c88.8.1797172322320;
        Sun, 13 Dec 2026 06:32:02 -0800 (PST)
X-Received: by 2002:a05:7022:b141:20b0:1b6:29be:c104 with SMTP id a92af1059eb24-1b629bec7aamr2288177c88.8.1797172321744;
        Sun, 13 Dec 2026 06:32:01 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b621faf433sm14811979c88.0.2026.12.13.06.31.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 06:32:01 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Ulf Hansson <ulfh@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>, Oleg Keri <okerixx@gmail.com>,
        =?UTF-8?q?Lo=C3=AFc=20Minier?= <loic.minier@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>, stable@vger.kernel.org
Subject: [PATCH] pmdomain: qcom: rpmhpd: Don't clamp nsp before sync_state
Date: Sun, 13 Dec 2026 22:31:51 +0800
Message-ID: <20261213143151.99447-1-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA1NiBTYWx0ZWRfX1NPnr0taHDIA
 mIvnvavuIXedLgnJs1QDTcr9N7ByGgRpWNWsBPVVnxC3BTzkXh8+/Sv7XNptsiro7NT9qcdLW18
 WEg4Nz+AHRRMVFOp10508QKiAPCqFZcHCN5SgzxFqzF8ZCzvYFZwOI9RS1l4ZpG2LReGdSlvNpc
 KXN4b2Ugd90p3ECRCyZ9lWBWJALJed9MozfH8rjQ6LaTFRwo0QdJrBR8BNoTa2fcKsMPbQujFig
 1CC6X8Ef4UrCSzxyW4zmpoyynAU7KPgVDZhDkur3s0/tCz4qt3Fc4/iMP2buZ/9McYcbPga3FAM
 8ruqP/DxooZxpC5iOsaTxVS2r4PqWKd8cfyMWUJ+OPAJmYowJVMbRnxylPK3mTs0gL8O+a8VeWe
 sG2lBSfxXjqzYObglbo6VvRKu4+8pAbhPTZ7tYNDXXR6BZSzLyY6JG4v+dokh3QMx/NEf8g53hE
 q9hiGoR1zmXOAvMbxAg==
X-Proofpoint-GUID: IS0VxZqGQY5sX4pHJuP2-Rv-RhEAfrBF
X-Proofpoint-ORIG-GUID: IS0VxZqGQY5sX4pHJuP2-Rv-RhEAfrBF
X-Authority-Analysis: v=2.4 cv=M6nYuCws c=1 sm=1 tr=0 ts=6b1eac63 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=NEAV23lmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=BeaDG398AyGL3gxsSecA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA1NiBTYWx0ZWRfX/5lLlztVXRy8
 pT+Ahz4uijMEU5rCuFcF7DXNTIeGgMMA+0OO27KeBaPgtee/eAx284UDaDAT9Lqa0izssGK3mUA
 V+omHScJa4+BuaNm14btfPQSpqiMi/c=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130056

Until rpmhpd's sync_state every vote is clamped to the highest corner,
for both the active and the sleep set, so that hardware the bootloader
left running keeps the rail level it needs until its driver takes over.
Nothing the bootloader leaves behind runs on the NSP rail. Its only
consumer is the CDSP, which Linux boots itself, so the clamp protects
nothing there. Yet once the CDSP's proxy vote touches the rail, nsp.lvl
is pinned at its top corner until sync_state.

On X1E80100 that breaks the CDSP whenever it is booted before sync_state.
This happens either because a consumer of rpmhpd has no driver and
sync_state never happens (e.g. CONFIG_VIDEO_QCOM_IRIS disabled, so
aa00000.video-codec never probes), or because the CDSP is booted early
from the initramfs. The CDSP reaches "running" and announces its glink
channels, then stops servicing the apps side without raising a fatal or
watchdog interrupt:

  qcom_q6v5_pas 32300000.remoteproc: timeout waiting for subsystem event response
  qcom,fastrpc 32300000.remoteproc:glink-edge.fastrpcglink-apps-dsp.-1.-1: failed to create endpoint
  qcom,fastrpc 32300000.remoteproc:glink-edge.fastrpcglink-apps-dsp.-1.-1: probe with driver qcom,fastrpc failed with error -12

The CDSP votes NSP through its own RSC, the same way the GMU votes the
GPU rails. Commit 89625a08484d ("pmdomain: qcom: rpmhpd: don't clamp gfx
and gmxc before sync_state") excluded those rails from the clamp for the
same reason. Exclude nsp as well.

Tested on a Lenovo Yoga Slim 7x (X1E80100) running v7.4-rc6 with
CONFIG_VIDEO_QCOM_IRIS disabled and the CDSP firmware in the initramfs.
Without this change the CDSP wedges on every boot and /dev/fastrpc-cdsp
never appears.

Fixes: 3a39049f88e4 ("soc: qcom: rpmhpd: Use highest corner until sync_state")
Cc: stable@vger.kernel.org
Reported-by: Loïc Minier <loic.minier@oss.qualcomm.com>
Link: https://github.com/qualcomm/fastrpc/issues/434
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/rpmhpd.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pmdomain/qcom/rpmhpd.c b/drivers/pmdomain/qcom/rpmhpd.c
index 3f50e7d5dd10..ab0565bd1220 100644
--- a/drivers/pmdomain/qcom/rpmhpd.c
+++ b/drivers/pmdomain/qcom/rpmhpd.c
@@ -1006,7 +1006,7 @@ static int rpmhpd_aggregate_corner(struct rpmhpd *pd, unsigned int corner)
 	unsigned int peer_active_corner = 0, peer_sleep_corner = 0;
 	unsigned int peer_enabled_corner;
 
-	if (pd->state_synced || pd == &gfx || pd == &gmxc) {
+	if (pd->state_synced || pd == &gfx || pd == &gmxc || pd == &nsp) {
 		to_active_sleep(pd, corner, &this_active_corner, &this_sleep_corner);
 	} else {
 		/* Clamp to highest corner if sync_state hasn't happened */
-- 
2.47.3

