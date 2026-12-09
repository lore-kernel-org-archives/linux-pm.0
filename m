Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813433;
	b=1wztBDpvuw4CWIxSWtY/fpJhpmyU+ESx+j1KC5rSqSURhCz+MILXxpbQtFI5LhfBFKZ+
	 nsA0fMorUnr/X6TQGnXXhwMCeOrweYFfUsDO88t3K8asUpTvhGe0jt3l10M+6NJENW0Nw
	 /DItTr4AynLKbNFS/1LE6SKhi/lHg9L6y4GvKcP+0QFR1ry9OXI8mkz1wXIc9Dhuq5QGq
	 AIFwyJ3o8l1s102eC3wVF3DGZXBJAyEpauHzylslNPTnceUKUOQSAmKY4g+RkUSZvCSYr
	 SmZphKzb0sKT8IjtAzXX5vJnW4An2wh48tJNdTTPXY2bFX+abNqsPvBDGl5ZVOxUWJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813433;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9ltzj9JgYXLGFWm6/5Zo1G0bIMb+V/3cN6bDOxktkvY=;
	b=aO43Pg+7i/BROevH4kSdP9dPoTzcTgnlWs/cuIvitHg/XQIqmz9wdfKx/bU55huMRYzh
	 9mx+js2K9MgsgEf7lJxxJ8DkdQpS3t/rglf3nW1GwOtkGeoHJAn9lB4OJ09Un6nYoDvTb
	 GoJaCMMnAVdF3XPpzNkDMYwR0WyqjXbhpVmGfBU6hGZV4bnboeIY0jNs0WeniKdGP9fsW
	 Hrfg6uuQMS5mSl1xski7f8G+WfxUJW/FyuMiNCnDtL+Gm0S+RENI4wYuH71D2QhF2WlHm
	 UTxjaJ7jBT+b/w2wHbeIJr2VoSQo8KnXm1Exjnoz+Wy5gcwfJmRmbec/SlbF8vxL7mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BJwO2TYV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X3d2cQ+u;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E4A7606A334
	for <linux-pm@vger.kernel.org>; Wed,  9 Dec 2026 10:50:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E4A7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BJwO2TYV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X3d2cQ+u
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASemW1407407
	for <linux-pm@vger.kernel.org>; Wed, 9 Dec 2026 10:50:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9ltzj9JgYXLGFWm6/5Zo1G0bIMb+V/3cN6bDOxktkvY=; b=BJwO2TYV+M0mO/5D
	c/pNc5rqPzC2YpNu51LZHd6jR/wguU/UIXR5/BQypAwj3b7GSX5TymrHDYeY2/+D
	bpQKcXpsoeoc46mLvY29qYh20flVUV1eIzYwYZCwEdPsdfoRSzxA15S6zjTo/veR
	LLx9uJfiCfxEwVhKdgi/5JZ+dyeaD20BX9SYhyqsenLwV3QcuOFvITjgVEoDUChu
	kp0tyWRfPLcaGIUVdkQJcx4OR5yE1ptbhpfkhfz9VB3dx9PnHrKyfTzVMYYE+CJz
	gliFG+bqNWvJi3YXYpUXcO4xxGgApCeyL1z6X0sbfQ26QFnUpImsDbCaXmGj91M9
	/B+bcA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeresb1fh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Wed, 09 Dec 2026 10:50:32 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55dc507006bso1851861cf.1
        for <linux-pm@vger.kernel.org>; Wed, 09 Dec 2026 02:50:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796813431; x=1797418231; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9ltzj9JgYXLGFWm6/5Zo1G0bIMb+V/3cN6bDOxktkvY=;
        b=X3d2cQ+u8BcB4rA0S1vLU4akTsWtDdkfTYIJjSxzydiA9aC8kT3FxxISHgdPDaf/aA
         GN3Vk3Dh8ilXeRk9zKVfD2SMmkMktlbOzz0nO8iEUWuo29KVVWe5Ae3nkhMjzy3H0dPg
         1nC/8204w/cciJHlmxnL+G3+jBTnyGBHCwJW1tGX4dMktd16O2IN+b9AOtSRSOGMGi3c
         qp5MWvGf9L2BdJ9H6TVhh8zrsZW4N4pu++gibwfB+q97TQnKWHMNafVDumms32l+WUhi
         16S8mratCiS3uAUeuAjgyoHDwVoYgJaxiXxO7oVa9wlsXWgZS3h8LseLUtqzXuwcDCsW
         hU0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796813431; x=1797418231;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9ltzj9JgYXLGFWm6/5Zo1G0bIMb+V/3cN6bDOxktkvY=;
        b=YcLQnai2TjoHtrrXan1d39aY9V33rCZtBNUO3TRGEz20wvAfF/H8CwYuglBp2TZNXz
         gJhJ8Vv3iFUgHi7bnLwFn5fLYyThT66Hy3vfHQdKkeT8fHFPfHU8htRR8Z6+v25kDDQa
         qK5Jxad8Eamih/pWmkhUBilV+ooE99g0UvfCcZagKHWIX1gK0692cPVMJ1zD2EUiWJRW
         NSUoDVVMhKccZvMSxX/ebZuZVQVuxZbwG1EkGZfjUGysqq78R1i5x+oyQ++QXDDdvN+h
         uO9fk6UPoxNjPb7e68/30yhxAhyIxzMu8vksyi/K+qIxa6weCEGp4cREIHmpQAOM6xsM
         JxAw==
X-Forwarded-Encrypted: i=1; AL+hErGOqXsVO8AVYwrlzYe73kB5QWFnCKa8CM6F1+Gsiu+tpCbmr45Y16565E63Kt1ya4gD8RDDuhCm2w==@vger.kernel.org
X-Gm-Message-State: APuU4Z+PT+lD9U8ZfB+CuIKZ/uAvg49WoRL8PTlUjy7hl3WUN/nXh8Y7
	I4w6l6l6N2IUQEfq0nM0fWMIeNsju+WGSUi0cRfkDgIHBbxy3CkjrnoRUA/JmrCzSHJ9gCvzk6n
	gQ777nXpw2gUhzmo+eDkGdfUkopbK7JbvXxQVWP4yj4Bq8l+xCzka6CS4PaPHKw==
X-Gm-Gg: AZFdTZc8o8SFm61p8RWTtorv+uvVPpvNAV4F8FSUYZ4ApbotCMioP8rkZMY28WVOJpm
	eAqfpr6IIUcvRDyjaPKVFs4e9KDismp6yJpNIURfhuv1XJIiodVThj51vLu5KZOexZ6xS2AjJBX
	IjDMYNj1R1D9AxFIlFkBR/wIY3Xdy6wOuiBuHhwxsTgrjjO8OqKN4+G1dEDdtrlm2jNKQHWKCjK
	XxgXUtUde1jMZwbnKjCutmlUS6KkC7KLn0g1+np1zLMEjzlI41IuemFpHo4yPAD6Xp46d0bNpss
	nc4vvO2R8nHGLxadZgGcEKKztY3eJmJoQgG5AGURtOJXmVP2GIT3/pQ+edPa/tch8dk1H6hBNBe
	xnrCbSOEwRkjTWmbN6HV5wG220LcG1nV8E6DmMdXHR9Sag2TWPjCFBQ4xrpFxrM/yLMSj9w==
X-Received: by 2002:a05:622a:7a0c:b0:55d:37a8:9d96 with SMTP id d75a77b69052e-55e84fc5912mr11973751cf.2.1796813431171;
        Wed, 09 Dec 2026 02:50:31 -0800 (PST)
X-Received: by 2002:a05:622a:7a0c:b0:55d:37a8:9d96 with SMTP id d75a77b69052e-55e84fc5912mr11973521cf.2.1796813430734;
        Wed, 09 Dec 2026 02:50:30 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc7a18sm68928066b.29.2026.12.09.02.50.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 02:50:29 -0800 (PST)
Message-ID: <6f100f27-7307-4fba-af52-dc9e3b2f285b@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 11:50:25 +0100
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/3] arm64: dts: qcom: sm8150: Add BWMON nodes
To: Val Packett <val@packett.cool>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Georgi Djakov <djakov@kernel.org>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261207183918.284220-1-val@packett.cool>
 <20261207183918.284220-3-val@packett.cool>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207183918.284220-3-val@packett.cool>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzOSBTYWx0ZWRfX2E1KIntauZMl
 sVrDKnIk+8pUN55IE1fHnlX1+W3ogdoHycpL9c0jhvkqEogPsAKxMc+Xs+7VI5+wuDA7m0+8nk4
 hhTCI+6jWRzhxwDK1f0uOGqC3/P9ieQ=
X-Proofpoint-ORIG-GUID: gCcunrIPjv4UktLOmb6j3YkvZQYP5y7g
X-Authority-Analysis: v=2.4 cv=brvZl0ai c=1 sm=1 tr=0 ts=6b193278 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=jTyTHdmRRXAO-zSSZMoA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzOSBTYWx0ZWRfX1L2/JYjR6RDs
 rVL4Kd8DbB68TfORU5AVZWfxtoNzJeDe2bR9oGNmg4viV6Mk65vmUXjvRKqAbTkb0ofGGT+Kp1N
 MIPX3IlRynKrziLgjA8ICWKECNKBjs+5Em5pXOA/2lf82oGGO/gv5wxCqj+YHMoLeS64KY3RR3K
 ALv4kJuLIkmrNJPLRHti9zn8y+O5C7sGr53vO1suxMTU9U5xxIhZEBpaQ35JA3rMDGMlQNWNtzh
 X6iqafeF0hSL6WTGXfMyP9o48bvqZs7DIp52JA4UO10JQbKLOjuH/wsWG1s3cgx3vg2qNewdMH1
 cvRqc+0EC9IdmTEHOw/pExrCp5k8Nt1+ZPx8Q3FdQx1/EtOqtzBvbSf0RHtv18IKFzBTWNCRvZT
 /G1yzEf4lajOlqCCQq9ueDDYEHEeWudDOViGqXPD5UR9A+EoRJbx2gY0T1Fig6jNSYwDvdma9iF
 7LavslYomcdnQeJPeFA==
X-Proofpoint-GUID: gCcunrIPjv4UktLOmb6j3YkvZQYP5y7g
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 phishscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 impostorscore=0 adultscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090039

On 12/7/26 7:39 PM, Val Packett wrote:
> Add the CPU and LLCC BWMONs (skip the NPU ones for now) on sm8150.
> 
> The OPP table is derived from downstream sm8150.dtsi/sdmshrike.dtsi.
> 
> While here, fix sorting order on the LLCC itself.
> 
> Signed-off-by: Val Packett <val@packett.cool>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
