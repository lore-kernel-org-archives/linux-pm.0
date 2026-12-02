Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796192053;
	b=KEQA2XighnvhrSkJhDZ2fJPIyuVwrKRdVvrNtjKSVJ+JizXquvzyUcmW+uNEG/eQ3Uzx
	 yX3a9N9R/snzR24868eY/WFsnKDc2uUyUrNY7J0zBoM4XaPF0cyuQsony0079CFEoe26c
	 rMAYb1GwVvtveYo2XXL+5PHQyvhO1wRMzW3WX/jkmiCkvfwEimRdEH0k5GClE0LKoJ2yy
	 awVaisjY3qoQJAbA5Mkj95qxF3Md/nDEDCBf2sseW27wvgsRvLs1tvemc8dkJ8E3i6nkr
	 6c/AIvTStr56HMyr+I27X2qJUWRPtjHBh8J16123VjhG+k9TCsDTbNJmPmdEAh/S/wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796192053;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=StxgIAySEE/P+PM1k81DkpJbuh5gwMOOd5HdVKou7rU=;
	b=rNPI3tFUtUFOhDK8/XMpgRitqh1VK3xnpavaa3rY+SZQtPKx2XuN3Y2MjMjZi3otsnHx
	 Xvbtr2NUbJk268/AaiAQ202osD4pB3PzkDycXYYgGve6P+viy/XjzUpmb3Iv713NqZAkl
	 cgqCZZ8HV7J3jvJwS+zGlfv5T8yICg6zBpPR26LCrr+E6oHVv6pnq8qViD6ZWuZ6fvzd8
	 pcMbBjwur8GuDoI/aHEp8e7jPt2opu36Fu/y31V/bn91GGj1bpDgTEsYfp5wS5Uyst7fs
	 fiD1kDh5jOQSjqCeTRkuBucD/2OPzr0m3h8ehgR6kTbNDqLRmgK1+vLaS1qlK5tc5Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HpJdI7KG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B+bLnf3+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2AEB606A327
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 06:14:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2AEB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HpJdI7KG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B+bLnf3+
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22u5DE327190
	for <linux-pm@vger.kernel.org>; Wed, 2 Dec 2026 06:14:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=StxgIAySEE/P+PM1k81Dkp
	Jbuh5gwMOOd5HdVKou7rU=; b=HpJdI7KG5I34yW1+cNbaf8vbzPBAlPA0vP2lEn
	bOCu8SvwMMYkKmXvMMpB6KD8gnX3JRISNqzEfySfY0xl4drDpCqNMHdjSKo6EiFu
	Z4i9M1V10dobvBNxpoZM+OEzcM5+wDY2iKnCjO5XxgC5rw9bUJTrBEfYKIyRDQQa
	S3jHDutxu9BRVjafs8wWgouQiu1KuBQ8jo3QgM7N6oAByBMbm4kTVK68IkuR2Ou+
	xHfNiLMcPpR2NJLPdLKZTki5XX0mphWU45N75YbtO3Juw6a83hP2Z6ilLi6WRaGD
	XPbOrhdEmQhCOyJSe0qPZ5+VvVpbSJqadELnfk8S9DGANjVQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4kya3b8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Wed, 02 Dec 2026 06:14:11 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-30c58d35c0aso1765498eec.0
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 22:14:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796192051; x=1796796851; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=StxgIAySEE/P+PM1k81DkpJbuh5gwMOOd5HdVKou7rU=;
        b=B+bLnf3+iecRDgAgEz8KEB01EvU24CS+2BZgKEbz+4pxarYbxZzghDfgL252unY7od
         7alAVFaEDbk+tISZebzhktmtFaAZvmFN4Y7JsvIrhKXHh5YE8zeUgzrbIyB7+VtWEL4i
         PBvyfRYSKohbtLhkO6jPxIwY8DBRCViIwgOT8Wzosn3JvS1OADRXC//iREKkf5u0eggc
         iOFTbupnkDDc7New7PB3W/bdb2/JTKfrULQj0qI6mVagtnvhLHOMRy9CYFgGK7mxZXWu
         8CDoIKoUDfkxaWJjfB+kal/5IfgMbaeizsUY6DnViKIdxLQJzwnMfSTGWSTKciAO1xx0
         etXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796192051; x=1796796851;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=StxgIAySEE/P+PM1k81DkpJbuh5gwMOOd5HdVKou7rU=;
        b=hXL2+JoS3oUUv8IeokbnOeARt67LE/D06nSfzSjRV3A1RvQBpa2EcMaRXlt71zBbUb
         39wR4N7kETJ7JCSIt6bRcHfD71DT+YstWFEIFHtAInsGGVheH+aR3UTPCxuT4xd1VeHW
         D7IE7TPHWaH/HBSW6aGcFTpUg1WWaMB4HQRN7MpQD5g6z006/KbPBjbIAidCu5nscrBe
         4nysT2VSZuUaf3abtPCmGZLTyioVTFGhwxNQrfblZfg0hpPTO1hSZ5wKe1acJFjYfXZ8
         yLh3gg1b9gP55iJUmw9aQhxFA/iEFWeNs/EtAJe+mZ4SKmPrlNmCqYddlfTeO8lXUzl9
         eGkw==
X-Forwarded-Encrypted: i=1; AL+hErHPONHQhiIte5Z2oy8x08rVvxkWG/ydF+RglOEp+/O3cKducV4ISKcnY3/QOonrO8k7Mpm0+8X9nQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/n7eBJn/830a77TGPfLqoRAjHOK6b79YCBT7FzU62YoGDmJ8rP
	AlgH8Px6s817SIkFbNsE9tSRoD0qU2j+jncjCLNrLehXlYBip+6giAdEiycuUYz+B5Y7PjVClj2
	TJnV0FJIz1hEapRFkfoZNeT6Pz7wv0u8gzL8/QrP5MwiMJuQ6mXXTjklgxfLrCQ==
X-Gm-Gg: AZFdTZfavEHSpLyX9TCxPOADMXv412t39Q7k7dT63PLWbag6ITL4heEdOuZWxxGPfHz
	4j5UwVpKqhJScnDKMOV+9ItoLJyom9JoZiLWzIbOSeZgEK6WhazL+RsSOsn0LuZlwy6BVz9nMJo
	5HInxCjwJdwSakpkXhVuGySXxpoydDH3NUa5kmYTDQwelg+wCMtoE0MZ9QujJQMNmBEbS/K2fKi
	2hTGbifvzKLomWiJDk1RzCyw9VZHkJdA5sm4aX9we1WNixmU4rLw05z2oFoXXRhhleD/ftiWpsi
	2l9C/7/HyDwGNprqAMd2kKBj61Dsg/TsTF7nQ8X2HVGT2hJJZpuh97WGNMMNeDdfwx+eqpqyeTj
	ui95T4DU9V2b7u62Aex+oPtsiKuFUEvbi/oULtL3cBQfpaHhpt3AN8RxokV4fmCsWl76RjKb+
X-Received: by 2002:a05:7300:6025:b0:384:cea9:a109 with SMTP id 5a478bee46e88-3856925debfmr60678397eec.0.1796192051152;
        Tue, 01 Dec 2026 22:14:11 -0800 (PST)
X-Received: by 2002:a05:7300:6025:b0:384:cea9:a109 with SMTP id 5a478bee46e88-3856925debfmr60678353eec.0.1796192050606;
        Tue, 01 Dec 2026 22:14:10 -0800 (PST)
Received: from hu-weiden-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567cafec4sm127308756eec.26.2026.12.01.22.14.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:14:10 -0800 (PST)
From: Wei Deng <wei.deng@oss.qualcomm.com>
Subject: [PATCH 0/3] Bluetooth: qca: Add QCC2072 support over the M.2
 auxiliary driver
Date: Wed, 02 Dec 2026 11:44:02 +0530
Message-Id: <20261202-b4-qcc2072-aux-v1-0-9e43386e5417@oss.qualcomm.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIACu3D2sC/12OzWrDMBAGX8Xo3A2Sav351PcoOaxXq1a0jmPJT
 gMh7x7FufXywSzsMDdRuWSuYuhuovAl1zyfGqi3TtA3nr4YcmwstNRWtYGxh4VIS6cBtys4E60
 J6MlbK9rTuXDK1134eXxx4WVr3vV1FCNWBpqnKa9D51ChQzMiKpbJ91Ea6xOFEHqtmF2kkQiTE
 f9UMHGtuNcN3d6m3iWcKcPUElco/DeXH7hokBC0ToTR++Ddx1zrYdnw9xlwaCOO9/sD/6b52AU
 BAAA=
X-Change-ID: 20261202-b4-qcc2072-aux-75d659a8c866
To: Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-bluetooth@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pci@vger.kernel.org,
        linux-pm@vger.kernel.org, quic_chezhou@quicinc.com,
        cheng.jiang@oss.qualcomm.com, shuai.zhang@oss.qualcomm.com,
        jinwang.li@oss.qualcomm.com, xiuzhuo.shang@oss.qualcomm.com,
        mengshi.wu@oss.qualcomm.com,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Rahul Samana <rahul.samana@oss.qualcomm.com>,
        Yepuri Siddu <yepuri.siddu@oss.qualcomm.com>,
        Vivek Sahu <vivek.sahu@oss.qualcomm.com>,
        Wei Deng <wei.deng@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Authority-Analysis: v=2.4 cv=O8ysLx9W c=1 sm=1 tr=0 ts=6b0fb733 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Q4ADRHCt9l04Z3JgEkEA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX7+zKOH1DDlhy
 E49xMVIE6+ODTb838jG4GMtbZeiyGEe87FNEr7V8puAaBIv4pxtR/rD2WJqKP+fuSfrsNzqmDx0
 cWTyTAHl+JST+wJ1wZZ1hB9cOcouWmM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfXyRldubZh0eoD
 gC5jG4YaVEq0BW/GR9Z/Y7DhReBTLU95ce8/xi/QGAfLm2gVk79xQLvkhCZk7BFPlyzXydio0Su
 ayz4rAdI9MHLaUdMieE1Kvf6jntq0W/HT86vdeFs6FMYYa46C2OfMTIfgJmJlgyuH/2URWsxc7x
 0zLjFMjTHzUsEGKRY743+TZ0JUy6XVyqVddqIfZY8hicJPb7gON2YSSft9qQTaYt3FzT/1cPOBD
 euEj3QiK+cqWYMW+nBksHXwjIUP8WUOqiZhaa6wD0KwDrI7wn268aXkqDzNgzSrpqHpEH5RBbpx
 jCZ4hTkr0jmf0sRdUfsUGgZvGV/iYa+TL8JOHTWJVPxJDrPjmAD11NpfAcitOzOKoYaTMhLq/rF
 pYF4u/5e4bI5QAUu3VifRlLa1YEV27Fel6kD0Rre1Nz2eCF9m89bZMSZlSu6hfw+QiSTh84wiI6
 /hNXC7FCslYTA6Lf7Eg==
X-Proofpoint-ORIG-GUID: ncOdOOoEv4e1e5D0FK75PGWTx5Exzqm1
X-Proofpoint-GUID: ncOdOOoEv4e1e5D0FK75PGWTx5Exzqm1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020024

The QCC2072 combo module is attached over PCIe and exposes Bluetooth over
UART. Like the other M.2 modules handled by the power sequencing driver, it
is not described in firmware and is discovered at runtime over PCIe.

This series adds QCC2072 on top of Manivannan's rework that instantiates
the M.2 Bluetooth interface as an auxiliary device, instead of creating a
devicetree node at runtime [1]. Since no devicetree node is involved any
more, there is no qcom,qcc2072-bt binding or compatible. Patch 2 uses a
plain auxiliary device name as the PCI ID driver data, and patch 3 matches
it in the hci_qca auxiliary driver.

Patch 1 adds the QCC2072 firmware naming (ORN) and the NVM + BCS
calibration handling in btqca, and routes QCC2072 through the same setup
paths in hci_qca as the other recent Qualcomm controllers.
Patch 2 adds the QCC2072 PCI ID to the M.2 power sequencer.
Patch 3 adds the QCC2072 auxiliary device ID to the hci_qca auxiliary driver.

History
=======

This series continues the QCC2072 enablement work previously posted by
Vivek Sahu and Yepuri Siddu.

Vivek posted the initial QCC2072 binding and driver support up to v5 [2].
Siddu later posted the RB3 Gen 2 Industrial BT-over-UART use case with
QCC2072 driver additions and NVM + BCS calibration handling (the first
of four patches is [3]). Rahul Samana carried that work forward in two
versions [5][4], based on creating the Bluetooth devicetree node at runtime
from the power sequencing driver.

In that thread Krzysztof objected to the qcom,qcc2072-bt compatible, since
a node created from driver code cannot be validated against a binding [6].
The same concern led to the revert of the QCC2072 PCI ID that had been
applied from Krishna Chaitanya Chundru's Eliza EVK series [7].

With the auxiliary device approach the name stored in the PCI ID table is
internal to the kernel and is not a devicetree compatible, so neither the
binding nor a devicetree change is needed. Compared to Rahul's v2, this
series therefore drops the binding and keeps only the driver changes, with
the QCC2072 case labels kept sorted as requested by Dmitry [4]. The
RB3 Gen 2 Industrial DTS patches from that version do not depend on how the
driver is matched and will be posted separately to the Qualcomm DTS tree.

Dependency
==========

This series applies on top of bluetooth-next/master and depends on
Manivannan's v2 series [1], which is not merged yet.

Testing
=======

Tested on lemans-evk with a QCC2072 M.2 module over UART, on top of
Manivannan's v2 series. The controller loads the ORN firmware (rampatch,
NVM and BCS calibration), hci0 is created and Bluetooth powers on and off
repeatedly.

[1] https://lore.kernel.org/r/20261130-pci-m2-bt-rework-v2-0-922fcad88987@oss.qualcomm.com
[2] https://lore.kernel.org/all/20260218114955.3970974-1-vivek.sahu@oss.qualcomm.com/
[3] https://lore.kernel.org/all/20260529175342.3363935-1-yepuri.siddu@oss.qualcomm.com/
[4] https://lore.kernel.org/all/20260727-rb3-industrial-bt-uart-v2-0-2d100f30e202@oss.qualcomm.com/
[5] https://lore.kernel.org/all/20260723-rb3-industrial-bt-uart-v1-0-3c8e580c09d1@oss.qualcomm.com/
[6] https://lore.kernel.org/all/9cc5af16-d95e-4f10-8b4a-5e29c136079c@kernel.org/
[7] https://lore.kernel.org/all/20260703-eliza_evk-v1-3-7624440bd76d@oss.qualcomm.com/

Signed-off-by: Wei Deng <wei.deng@oss.qualcomm.com>
---
Krishna Chaitanya Chundru (1):
      power: sequencing: pcie-m2: Add QCC2072 BT PCI device ID

Vivek Sahu (1):
      Bluetooth: qca: add QCC2072 support

Wei Deng (1):
      Bluetooth: hci_qca: Add QCC2072 to the PCIe M.2 auxiliary driver

 drivers/bluetooth/btqca.c                 | 72 ++++++++++++++++++++++++++++++-
 drivers/bluetooth/btqca.h                 |  2 +
 drivers/bluetooth/hci_qca.c               | 22 ++++++++++
 drivers/power/sequencing/pwrseq-pcie-m2.c |  2 +
 4 files changed, 97 insertions(+), 1 deletion(-)
---
base-commit: 7a1a7a5baa1e0f84d0568fc999421ee7dcbccaf5
change-id: 20261202-b4-qcc2072-aux-75d659a8c866

Best regards,
-- 
Wei Deng <wei.deng@oss.qualcomm.com>

