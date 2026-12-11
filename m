Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011109;
	b=2KdCtCLykCYcKdOrAUaKQhzAJftdHjzmapXZ4zuFkcgAUaPtRmoFZq08E9k11Bx/akSv
	 gUdzBoqPhAWcwnM2pi1jPjXCCP2fgINnRRw2zuK7cpWE1olDLb7SVl0b5aaN4UVgHOvtv
	 0CxkS3mD9zcXfJL91Xqe+XTi6B6C6sUUVJf/i+lGVYlbhirq0Tb1aBor2K0ElW6qKFAiU
	 ECaqSCqZEpgqHJ6+qHL+XX7E094RRVfs3xKxiKzNVtriWQraeLPTXOmSKrML7V6EKnO17
	 voahyK/6Er1kprpkxeJsCZwJl31kEeHQJFgpkgaLA1gXf5O5jFKE69FEN6zfAlEJsIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011109;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5dTjGgz63SQnF2+KxsSb8FPbu1zUVc9DLYnYPOFf7kA=;
	b=eKmVExJX0mJUPGOGJ9AdwwmRvJnmXTtEZLpuI+y+yFtfZg8vlVD3vg1kXua9WE8iFYzD
	 68J7NZPAZE3DaHCKuJDTxVBU3hgp3Skv7oa710mf2E3vo7g6oXVY2hDM+/IGHVe/YvkXS
	 4h36HmBQvovP0tf3Rpw+VHc1XLUQmklu7m7fhEhfAWUMCwmmfslsgcgiBFLnADqnYef2Z
	 KSn63d9B5ekGG5mfQMGosWUt5D1ROAxWiSCqIMuJmt6dTvtha6sQA7L86P++b22p03eZ2
	 l6YktPHCU1yw+7qXwhyY/92qEUlwIxIj74oboIwe617mAxVffh9n7u82ht35AjmnuXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Za0L/TqZ";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PR3x4ruw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB8B0606A68E
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 17:45:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB8B0606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Za0L/TqZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PR3x4ruw
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBH4P4A2013783
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 17:45:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5dTjGgz63SQnF2+KxsSb8FPbu1zUVc9DLYnYPOFf7kA=; b=Za0L/TqZw+odzi9h
	Nv2uUr9wBdsejd8TQAxOK5x2WqjUONCgziot8KGHHrmjLLX8L1UCkj53vE2WBPLd
	Ve83y9ZzT7GjhaUTOuEQJGN7o5aE8kMdfkr9WMES0mZBeTddCfO6xZ0poOxL+gna
	QTyQzl2sBlZh0uNTy6Bl8lz19gg7lbXzLwct6E/kInGtkc4cSEKAAs5Vh+p1/iTV
	OZCY4IwPLgtrzkw+YhFvY0a8Zwxx1F131XeZqhv4ARpCcSAVKIxUjva6O82uSfGi
	QbncsKKctrwmZFuYVOaXCVHT6H/DWDkf+qG+NupgaD3K7YAg8VdVVCFFFF4c3BuG
	1LktUA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgn8nr66e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 17:45:07 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8bfe396acb4so951463b3a.1
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 09:45:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797011106; x=1797615906; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5dTjGgz63SQnF2+KxsSb8FPbu1zUVc9DLYnYPOFf7kA=;
        b=PR3x4ruw+UNFMI7OfqmHHZHW25+iYOTzsnyhMYK5r+Zmi6nU3O+fbnNYjBkdhnnipH
         7aCgT6ZZo9+Vxz5Y9aforXAsfg+YWG7BOXCL2+Ohn+TncFDQ34ypDhZRrC4M4cgkEDge
         S+qGrSD6n8MsHa8NDupGivABhzHxUxvtlwReSZi0B/ouzm5uIjNe5sDmHG9FlH1bcCh0
         DPeGAghmDFXwfLnnPasLZlQ3oXjxXhIHkV2r4lNxlE4VKeW1HMhyPdfo1Wcd9nT/oLDw
         lne2EwwByU7q5I7ZcLZ0goG6FS0PU/t6mdQ7ub9nBcmo4b7pzmYe314JWLg1EXaLVicY
         do3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011106; x=1797615906;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5dTjGgz63SQnF2+KxsSb8FPbu1zUVc9DLYnYPOFf7kA=;
        b=2Zd4hak4KTFv5qXYqDSlKsmy+wcFbTLZbXyh/+N5RIKx/qpbDulOjmcVx9wk/OPOLX
         BhIT62tA0ebDJN7D6VIEhZq0Oj2a5Mrnd9ZiXdwQpN4Qvp0rhnA3daN97v5+637JcYiW
         2U4wrrDd5KxVrXm8cUHZfVTcIYzYGIt4RnGRa6HXc+HOQvWJVRWXtQMRxSmD5EjZsKyx
         Cbl7gVXG/3L2ad5BvRDbkQwKyixSR5pS2JQml9PWQbJmoMA93Qjgm/YahUHrCsZejS2a
         QYf9ZdiA3hX1Lz9ILHFv14yLktVSJ9bk5MdFIu3fMbbV2YMhzD40QNzpHO203l17qvBE
         zHKA==
X-Forwarded-Encrypted: i=1; AL+hErF7FBk/ufNYbxRaZKbmyGQ/gYS12mt6ffJZ1svSWmgKfBjE6Qj1hj8V7YEUvVdk7UYxk2PbgqQ3tQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGAHc6ixTClVqhuj4i+zr5BqhS2XKoWKypsimRWgw/lt2xQgmr9
	jLvFgYjIQUMqvtsEZeEKTuWot8PK5+2es3dW41jORo5GSvrg+vTqVgWHQn+rAI1Zuq8HZ8gMTqN
	v7wX0jzOVOTruFrEce9DSBzr2V5pc251XX2BT38bCGhae9QxstaVuKweJMFywWA==
X-Gm-Gg: AZFdTZfvwAx3D51jViqBuyPL9RRv2n6yasLgsUbef9YtxRVyBqLVbv5pQ/la3njtoD7
	Syc5jWU37/lF/6N4YVn+r5fk0aDPtM/55ziifInHPkORL1/hHMHFIT1ZHpQKJQoxZDDvA0BSO4P
	A0jLf1NzOT0/HgIa2raNv0zV3UjcFTSVSlzIhMsJh00SPPE6PSkSwu64Qgd95ceudhlDnQqUKzd
	Itt1RoIUlpVtj4ffhWiSOK176VDB7RVHiHvRw7t0T+brCA1VCrGIItuh3fcjOJzXbc80N7jWpsk
	nYKmQwi/v1RobMwxiM2DaNDuqqLrzXVhl/YIXgQiVSqif/fSVdcjE5hrSrU+oc3Pml9UYEoJrAV
	AW81E62lGvMtTbilhXl9qisOEZ25NzDVWR3P2GUNSq5AeZ1ynHJQ5+k/VkPjjKsAjv2z7i4ZgaK
	rbzbdez5U=
X-Received: by 2002:a05:6a00:8c0f:b0:8e0:8137:5277 with SMTP id d2e1a72fcca58-8e7c1156fd7mr3532525b3a.0.1797011106128;
        Fri, 11 Dec 2026 09:45:06 -0800 (PST)
X-Received: by 2002:a05:6a00:8c0f:b0:8e0:8137:5277 with SMTP id d2e1a72fcca58-8e7c1156fd7mr3532483b3a.0.1797011105343;
        Fri, 11 Dec 2026 09:45:05 -0800 (PST)
Received: from hu-ptalari-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f25506c7sm2236549b3a.42.2026.12.11.09.44.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:45:05 -0800 (PST)
From: Praveen Talari <praveen.talari@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 23:14:32 +0530
Subject: [PATCH v4 4/8] serial: qcom-geni: Use geni_se_set_rate() for
 source clock configuration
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
Message-Id: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-4-7b44d4c13aec@oss.qualcomm.com>
References: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-0-7b44d4c13aec@oss.qualcomm.com>
In-Reply-To: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-0-7b44d4c13aec@oss.qualcomm.com>
To: konrad.dybcio@oss.qualcomm.com, Sudeep Holla <sudeep.holla@kernel.org>,
        Cristian Marussi <cristian.marussi@arm.com>,
        Ulf Hansson <ulfh@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>, Mark Brown <broonie@kernel.org>,
        Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        Andi Shyti <andi.shyti@kernel.org>
Cc: mukesh.savaliya@oss.qualcomm.com, chandana.chiluveru@oss.qualcomm.com,
        arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-serial@vger.kernel.org,
        linux-spi@vger.kernel.org, linux-i2c@vger.kernel.org,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797011074; l=4422;
 i=praveen.talari@oss.qualcomm.com; s=20251114; h=from:subject:message-id;
 bh=bkwkKvYTCa+dTX2+R4+Y3Ekt1OpKfigCi9LLYaFDkPk=;
 b=iZYvKcLTuF5knhqhP33RZToe1dJzBPMixqxIoJovEUoRN/hg/jaHL6QR5/HcVMfIyNjM22WqY
 8U/SrBXcRDyB4lsmvIlXwt6ex+WnYjpn5gDP3XawZsRuRCLaRlZ5k46
X-Developer-Key: i=praveen.talari@oss.qualcomm.com; a=ed25519;
 pk=NGK/88fjyHXgfhIKwag7+uIytOmyOypvZ/hDFaYPEss=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfXw3qULiFHCf1A
 1dEhwuAUHxwHRP9K0OjjBxe3dzJn+wsDGRFc0OWRh28Ui+aZGUmqRKWCrA8jo1J/U3/+Hb3Hyq4
 +UH5kUs1yIhWwoE9hrKaZ6fz8oaXFJs=
X-Authority-Analysis: v=2.4 cv=L5+I0OT8 c=1 sm=1 tr=0 ts=6b1c36a3 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=_eeGUSGHzPgYkwSUgSAA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-GUID: tjlFuxhjJm3SiZRn50w8eE8nlzvCMsJz
X-Proofpoint-ORIG-GUID: tjlFuxhjJm3SiZRn50w8eE8nlzvCMsJz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX9dyuCniBx8bu
 e3AwNt3D875mMoohJYPV7xrWV54P0YLbuvFQlndd7uf1qbwaS0SnrNP8dlZ7lB2Dktn+77avaNs
 AeXjqc1+HiXljkrTEWYkEN72nhJxoUe/jmyCQWgCL26vtoiUzjiGVITivbKefJLyqDKIPSfjqrm
 yrvubHx3z+7oKbp3i9l+2KMkrus3TG8mAaHYs+/ablCo4D23AV5zVHatNqNGTZrxfP+Wh0MunO8
 Pg9FDQcxVTgTePucvl7yzwqhs/4H6s9C3qbrp+OZRsu5yHG5xjqmpl0iCgme1Hqm+k66XT9c5e0
 gAl1OvxQ7J/O5UfmS63wYMdYYi2IsNOVcG1jLo6eiHT7DXJAmT1UfTSye0HpI5GzLYnMoA9zTJf
 XydtZh2wpW2yroyvWT12vdUlnLZmvolHzeAKk69eMAQg7JgQ990mopym3i/EagHOztJeU7d2Opp
 nCedkCpT5jhvPoVGrsg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 adultscore=0
 impostorscore=0 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110070

On the SA8255P platform there is no Linux clock handler for the SE
source clock, so the driver has no way to compute the divider needed
for a requested baud rate. To work around this, firmware instead
exposes the SE HW supported source clock frequencies as OPPs on the
perf domain device.

geni_se_domain_attach() now populates clk_perf_tbl from
the performance-domain OPP table, allowing firmware-managed
platforms to use geni_se_clk_freq_match().

Call geni_serial_set_rate() unconditionally from
qcom_geni_serial_set_termios(), and use geni_se_set_rate() instead of
dev_pm_opp_set_rate() so clock programming is handled centrally by
the GENI core, independent of the underlying clock-control mechanism.

Reviewed-by: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>
Signed-off-by: Praveen Talari <praveen.talari@oss.qualcomm.com>
---
 drivers/tty/serial/qcom_geni_serial.c | 26 ++++++++++++++------------
 1 file changed, 14 insertions(+), 12 deletions(-)

diff --git a/drivers/tty/serial/qcom_geni_serial.c b/drivers/tty/serial/qcom_geni_serial.c
index 123d1395c7ce..88b64db0ce06 100644
--- a/drivers/tty/serial/qcom_geni_serial.c
+++ b/drivers/tty/serial/qcom_geni_serial.c
@@ -113,7 +113,6 @@ struct qcom_geni_device_data {
 	bool console;
 	enum geni_se_xfer_mode mode;
 	int (*resources_init)(struct geni_se *se);
-	int (*set_rate)(struct geni_se *se, unsigned long baud);
 	int (*power_on)(struct geni_se *se);
 	int (*power_off)(struct geni_se *se);
 };
@@ -1461,7 +1460,10 @@ static int geni_serial_set_rate(struct geni_se *se, unsigned long baud)
 
 	uport->uartclk = clk_rate;
 	port->clk_rate = clk_rate;
-	dev_pm_opp_set_rate(uport->dev, clk_rate);
+	ret = geni_se_set_rate(&port->se, clk_rate);
+	if (ret)
+		return ret;
+
 	ser_clk_cfg = SER_CLK_EN;
 	ser_clk_cfg |= clk_div << CLK_DIV_SHFT;
 
@@ -1499,7 +1501,7 @@ static void qcom_geni_serial_set_termios(struct uart_port *uport,
 	/* baud rate */
 	baud = uart_get_baud_rate(uport, termios, old, 300, 8000000);
 
-	ret = port->dev_data->set_rate(&port->se, baud);
+	ret = geni_serial_set_rate(&port->se, baud);
 	if (ret)
 		return;
 
@@ -2059,15 +2061,19 @@ static void qcom_geni_serial_remove(struct platform_device *pdev)
 static int __maybe_unused qcom_geni_serial_runtime_suspend(struct device *dev)
 {
 	struct qcom_geni_serial_port *port = dev_get_drvdata(dev);
+	int ret;
 
-	return port->dev_data->power_off ?
-	       port->dev_data->power_off(&port->se) : 0;
+	ret = port->dev_data->power_off ?
+	      port->dev_data->power_off(&port->se) : 0;
+	if (ret)
+		return ret;
+
+	return geni_se_set_rate(&port->se, 0);
 }
 
 static int __maybe_unused qcom_geni_serial_runtime_resume(struct device *dev)
 {
 	struct qcom_geni_serial_port *port = dev_get_drvdata(dev);
-	struct uart_port *uport = &port->uport;
 	int ret;
 
 	if (port->dev_data->power_on) {
@@ -2076,8 +2082,8 @@ static int __maybe_unused qcom_geni_serial_runtime_resume(struct device *dev)
 			return ret;
 	}
 
-	if (port->se.has_opp && port->clk_rate)
-		return dev_pm_opp_set_rate(uport->dev, port->clk_rate);
+	if (port->clk_rate)
+		return geni_se_set_rate(&port->se, port->clk_rate);
 
 	return 0;
 }
@@ -2160,7 +2166,6 @@ static const struct qcom_geni_device_data qcom_geni_console_data = {
 	.console = true,
 	.mode = GENI_SE_FIFO,
 	.resources_init = geni_se_resources_init,
-	.set_rate = geni_serial_set_rate,
 	.power_on = geni_se_resources_activate,
 	.power_off = geni_se_resources_deactivate,
 };
@@ -2169,7 +2174,6 @@ static const struct qcom_geni_device_data sa8255p_qcom_geni_console_data = {
 	.console = true,
 	.mode = GENI_SE_FIFO,
 	.resources_init = geni_se_domain_attach,
-	.set_rate = geni_se_set_perf_level,
 };
 #endif
 
@@ -2177,7 +2181,6 @@ static const struct qcom_geni_device_data qcom_geni_uart_data = {
 	.console = false,
 	.mode = GENI_SE_DMA,
 	.resources_init = geni_se_resources_init,
-	.set_rate = geni_serial_set_rate,
 	.power_on = geni_se_resources_activate,
 	.power_off = geni_se_resources_deactivate,
 };
@@ -2186,7 +2189,6 @@ static const struct qcom_geni_device_data sa8255p_qcom_geni_uart_data = {
 	.console = false,
 	.mode = GENI_SE_DMA,
 	.resources_init = geni_se_domain_attach,
-	.set_rate = geni_se_set_perf_level,
 };
 
 static const struct dev_pm_ops qcom_geni_serial_pm_ops = {

-- 
2.34.1

