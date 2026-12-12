Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.64.187
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797053228;
	b=bK59ffZY8zRUzq/6WBM7ux42zqWvpRvGeMdHXFvKNK2wKJ+d9lIm5W1ZMeeM7m3QOyjg
	 eNNbbN7zyB4qyGE8e7w/plF2TbmTD3E+nUY+rs598opTHvsJzJqk7VxjxN9yToyFYdYes
	 wz6Jj+88Gnlu05WwBfu76IieqyiG39+gNscGpUp/UavSl1Cd4yzsHiv7u+YfkRJxihWLC
	 eCxc+weHE8BEPMvG8+2fMXOKTTJ9wkq4qgeAHH1Kvb6+KxEZ4U393Zi8sdBLbC5a1C401
	 X1acqDQEDYHSb0CY37bCgQj+gFpWyVjwGoYalcHAMy2Py2DC/uvhTLl0BuMMJS5ylnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797053228;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Info-Out:X-JNJ:X-Apple-Category-Label;
	bh=xSgkhX8/ZhkOCVphs0WpnbIi6Zpeeo55JdEGwedpNV8=;
	b=NEdSE08IkXWukBa31zWig7O+Mr14GQLoSAFTBXcEyZaWWK1cNhLWbxB4gssavL/+le2U
	 G03KZhKSD94qrDVs3EeGbN4Blj6CHhka69xkiGD8NmJco53zszOZr/wG/iem9Gv2H3Nlh
	 y66xGToqtkyamAWIk8XoSUYpSqDeW+0mGZtdRoWUDVzL4l1YtFwvE1379hZzs0y84UWaD
	 kZnnQH5SIQpjZbbs3KC7FQapc/y6WWJOc9+lIScYhuYWkeguAjCmCQ3zHWEVt8aImAq8T
	 JMnf0uBk5XBuSkS5bWMlxBjktGJhuY9t+x/Khhfr9qidFfpFCt80mxrbAOdgW9e7zqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=QTchE2ik;
	arc=none smtp.remote-ip=57.103.64.187
Received: from outbound.pv.icloud.com (pv-2002b-snip4-6.eps.apple.com [57.103.64.187])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9D02606A685
	for <linux-hardening@vger.kernel.org>; Sat, 12 Dec 2026 05:27:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9D02606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=QTchE2ik
Received: from outbound.pv.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-1a-100-percent-9 (Postfix) with ESMTPS id 29251180015C;
	Sat, 12 Dec 2026 05:27:06 +0000 (UTC)
X-ICL-RepId: 01a268b8-1cab-72e3-b41d-c2832baef21b
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1797053227; x=1828589227; bh=xSgkhX8/ZhkOCVphs0WpnbIi6Zpeeo55JdEGwedpNV8=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=QTchE2ikvnQQj1qQ0SbCxZaW4VsrPBqhHABkF8XYnQmye2NBW/QVIh7un5OvoXxcEP7tXHpYWoHJ9qRu+z1gghMEG7ZE+SGDw1v4eKIx6C0ur4ltwV3c4R4aE8qzmHrmmE7cgfKWLP+XtoXfnWom8GB4lP6ucObfZ7kzHDm42l3KIRfZnufcJAVXSirNZn/ITRI1jilb26Gh+8+H2Vw4pmzAZBD4pToInHmFtg557Xi+lTj37pRf6ppmbO5L6HGv4q7fhL/Nygsbcs5IQqfDX4dkGRIqeGdQ1xV9a/Vrkx/UhpG/YiOHnvXt0hRyVtmGbFir4rGC/IySBICxpmY7fQ==
Received: from 260522-nscell (unknown [17.156.192.29])
	by p00-icloudmta-asmtp-us-west-1a-100-percent-9 (Postfix) with ESMTPSA id 9F79718001FF;
	Sat, 12 Dec 2026 05:27:02 +0000 (UTC)
From: Wenmeng Luo <lwmacct@icloud.com>
To: Kees Cook <kees@kernel.org>
Cc: Andy Lutomirski <luto@amacapital.net>,
	Will Drewry <wad@chromium.org>,
	Shuah Khan <shuah@kernel.org>,
	Tycho Andersen <tycho@tycho.pizza>,
	Christian Brauner <brauner@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	linux-hardening@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wenmeng Luo <lwmacct@icloud.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] seccomp: do not return EPOLLERR when seccomp_notify_poll() is interrupted
Date: Sat, 12 Dec 2026 13:26:53 +0800
Message-ID: <20261212052654.422921-2-lwmacct@icloud.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212052654.422921-1-lwmacct@icloud.com>
References: <20261212052654.422921-1-lwmacct@icloud.com>
X-Mailing-List: linux-hardening@vger.kernel.org
List-Id: <linux-hardening.vger.kernel.org>
List-Post: <mailto:linux-hardening@vger.kernel.org>
List-Help: <mailto:linux-hardening+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hardening+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hardening+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hardening+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDAyMSBTYWx0ZWRfXw89d1rgRSBbt
 AZPg9iGTCM4Q7GDQpGV2lshuFkk1frbml8MkRXN7W4deBurfNHnOhT/zGYzeQDrqKNUBhSgNoC2
 TCB5652XUG6J8coyxOdxwh/KIlLMY1QtaBRm5/X6o49uLduppty67AKBBRKxZMDxNgPa3WkDXj7
 S+ZEWu0RHFcyvKFQD0Zz0alBVOEvo3hg136+F5/qMRYFyUTjwWF2PqPwMzoBFPLaMkteD+dTlH2
 Tmb7TFvfcBArWtvRqechFmlkw2CTeBaMN8eFJaWJ8dbxg1MTfRGL1xiRP8BzEcXr5kR9BaDUYNB
 AKfSEoWxRsF1xdYpoQRH/Z0lOWbh3VlVoqmyu+ORAylbW2OZ8PXfPTogry32Js=
X-Proofpoint-GUID: zxZDfSLQq-7XP18jDXijzu5QrFfm2sQE
X-Proofpoint-ORIG-GUID: zxZDfSLQq-7XP18jDXijzu5QrFfm2sQE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDAyMSBTYWx0ZWRfXwMcpxT7pFrKf
 FXsS/gGftCOrK/fLZ6TE2MymGtpP/kVoR4xz98axCfj130lScLC7QWhhF6U1DeGrGGZIshaiPJO
 Fm36COA/VkA2dQ20X3DHTzZpnCX58lg=
X-Authority-Info-Out: v=2.4 cv=RJImjIi+ c=1 sm=1 tr=0 ts=6b1cdb2a
 cx=c_apl:c_pps:t_out a=aW9mcIavGNWWFvFFKOxBSA==:117
 a=aW9mcIavGNWWFvFFKOxBSA==:17 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10
 a=3AWeltsKVFsA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Lz8lNifEoAKVmCoaIBl5:22
 a=nt9yOg7Ld-NCdoK0S7LV:22 a=VwQbUJbxAAAA:8 a=v3ZZPjhaAAAA:8
 a=kiBseaarziTgBG67MbcA:9
X-JNJ: AAAAAAABz9IYqAviwuQbl+cmEx5379/0YkRPFfzecfUMTKtHN8RTzhdVfGaHsD6wX/tXne
 ZMyNH/pCWuuwOFbq3i7vEy5OeWq/hZt/SOKcRX5ljJMahNNCAfJzPxRewA1U5AyAoJVfN/
 //vBVYLBK3xwkNAqv18tq9jiJtn1re/QrB4DN5svK4Nr5LgNnZaZAoJ2YWcnXs//URzoTn
 A5Pt0wf23wlDvYf/k6V+YQdnYxbhnLc/UJNMDDnxQvf+/zrhQaiOEtmgDvWsb2HorvCvgJ
 SU5Tod5+DUpr35da37xDp+2sYo2DenjsccpPBuAPCOKMaWYxYCiUlFB6SE5oNVi8npC3dp
 qMEyIa7BE6Gg5BkrRnVvHuZBS7G+No/H74ywtm3ipGi2W1XAbVhFo85zV1bdGyl0OaujgU
 9jJ/4cIn+IvwxDW9+XI9fyMp9gUfADxp8hM6DX92divKzqzRImyD3idj/5g8yG801MXOmb
 w8kCl7BcSDw9+U8ydPk6+eT2TkYzyCy23n2cMhIR9DSdg6wg4aHgbCtDMrtjhnFrNQSmlJ
 KMqFBDPjfvN2dKCUxTvA281fn8y/+ydvMS54BrRPQf5U5sQ3hjlfzjVyp9dJbh/LMy0TOz
 O83oOQJl6CaAx5owEsbWNlfYeiVDxa2m9+yVLnwj+Ntf4FWbLmOrlH3sC8bOogTimDA0Wp
 6wSydUd+Ve3/4Nj+gxSSW0Y8mXnO/2E11yVr1mAgb+IXW9KeYLt2F2SiKlGarzbCiEOKim
 JLu4QxW0gyHD/UNvbEjZadJj+I99r1CVOT3R0MMUyDU/JCNiPkHnP4awONbgpH5QIgX1M3
 nfBrGZlxm78gvBOS3ihj0JUqh/D2xkwoi15DahTeNV2KsXMFphyO/Oj1TDn8RfiW5Fh8KR
 +trAemQw==
X-Apple-Category-Label: MTgxOTY5MzM5MTE6JGNhdGVnb3J5JF9QZXJzb25hbCw=

seccomp_notify_poll() acquires filter->notify_lock using
mutex_lock_interruptible() and returns EPOLLERR if interrupted by a
signal.

When filter->notify_lock is contended (for example, while other
supervisor threads invoke SECCOMP_IOCTL_NOTIF_{RECV,SEND,ID_VALID,ADDFD}
or tracees queue notifications) and a signal arrives at the polling
thread (such as SIGCHLD or Go runtime's SIGURG asynchronous preemption),
seccomp_notify_poll() aborts and reports EPOLLERR on a healthy listener
file descriptor.

Because EPOLLERR is reported unconditionally by poll(2) and
epoll_wait(2) (and mapped to both readable and writable by select(2)),
and any pending EPOLLIN/EPOLLOUT/EPOLLHUP bits are omitted, userspace
supervisors cannot distinguish this transient signal interruption from a
real error on the listener fd. Supervisors that close the listener on
POLLERR permanently break syscall interception for all processes using
the filter, causing trapped syscalls to fail with -ENOSYS.

Returning 0 on signal interruption instead of EPOLLERR would also be
incorrect: although poll(2) turns a zero count with a pending signal
into -EINTR, epoll (ep_send_events() and ep_insert()) and io_uring drop
or fail to queue items when vfs_poll() returns 0, risking lost
notifications.

Acquire filter->notify_lock uninterruptibly with mutex_lock() instead,
matching other core ->poll() implementations such as perf_poll() and
ep_eventpoll_poll(). filter->notify_lock is already taken
uninterruptibly in seccomp_do_user_notification(), seccomp_notify_recv(),
and seccomp_notify_release(), and no critical section under it blocks on
userspace or completions. If no events are ready and a signal is
pending, poll(2) and epoll_wait(2) still check signal_pending() before
sleeping and return -EINTR cleanly.

Fixes: 6a21cc50f0c7 ("seccomp: add a return code to trap to userspace")
Cc: stable@vger.kernel.org
Signed-off-by: Wenmeng Luo <lwmacct@icloud.com>
---
 kernel/seccomp.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/kernel/seccomp.c b/kernel/seccomp.c
index 3eecba5cc..84b5e335c 100644
--- a/kernel/seccomp.c
+++ b/kernel/seccomp.c
@@ -1871,8 +1871,7 @@ static __poll_t seccomp_notify_poll(struct file *file,
 
 	poll_wait(file, &filter->wqh, poll_tab);
 
-	if (mutex_lock_interruptible(&filter->notify_lock) < 0)
-		return EPOLLERR;
+	mutex_lock(&filter->notify_lock);
 
 	list_for_each_entry(cur, &filter->notif->notifications, list) {
 		if (cur->state == SECCOMP_NOTIFY_INIT)
-- 
2.53.0

