! nng.F90
!
! Author:  Philipp Engel
! Licence: ISC
module nng
    !! Auto-generated Fortran 2018 interface bindings to `nng/nng.h` of NNG v2.
    use, intrinsic :: iso_c_binding, only: c_bool, c_char, c_funptr, c_int, c_ptr, c_size_t, &
        c_int8_t, c_int16_t, c_int32_t, c_int64_t, c_null_char, c_null_funptr, c_null_ptr, &
        c_associated, c_f_pointer, c_funloc, c_loc
#if HAS_UNSIGNED

    use, intrinsic :: iso_c_binding, only: c_uint8_t, c_uint16_t, c_uint32_t, c_uint64_t, c_unsigned

#endif
    use :: nng_util
    implicit none (type, external)
    private

    public :: c_bool
    public :: c_char
    public :: c_funptr
    public :: c_int
    public :: c_null_char
    public :: c_null_funptr
    public :: c_null_ptr
    public :: c_ptr
    public :: c_size_t

    public :: c_associated
    public :: c_f_pointer
    public :: c_funloc
    public :: c_loc

#if HAS_UNSIGNED

    public :: c_uint8_t
    public :: c_uint16_t
    public :: c_uint32_t
    public :: c_uint64_t
    public :: c_unsigned

#else

    integer, parameter, public :: c_uint8_t  = c_int8_t
    integer, parameter, public :: c_uint16_t = c_int16_t
    integer, parameter, public :: c_uint32_t = c_int32_t
    integer, parameter, public :: c_uint64_t = c_int64_t
    integer, parameter, public :: c_unsigned = c_int

#endif

    integer, parameter, public :: nng_duration = c_int32_t
    integer, parameter, public :: nng_err      = c_int
    integer, parameter, public :: nng_time     = c_uint64_t

    integer(c_int), parameter, public :: NNG_MAXADDRLEN    = 128
    integer(c_int), parameter, public :: NNG_MAXADDRSTRLEN = NNG_MAXADDRLEN + 16

    ! enum nng_sockaddr_family
    integer(c_int), parameter, public :: NNG_AF_UNSPEC   = 0
    integer(c_int), parameter, public :: NNG_AF_INPROC   = 1
    integer(c_int), parameter, public :: NNG_AF_IPC      = 2
    integer(c_int), parameter, public :: NNG_AF_INET     = 3
    integer(c_int), parameter, public :: NNG_AF_INET6    = 4
    integer(c_int), parameter, public :: NNG_AF_ABSTRACT = 5

    integer(c_int), parameter, public :: NNG_DURATION_INFINITE = -1
    integer(c_int), parameter, public :: NNG_DURATION_DEFAULT  = -2
    integer(c_int), parameter, public :: NNG_DURATION_ZERO     = 0

    integer(c_unsigned), parameter, public :: NNG_FLAG_NONBLOCK = 2 ! Non-blocking operations.

    ! enum nng_pipe_ev
    integer(c_int), parameter, public :: NNG_PIPE_EV_NONE     = 0
    integer(c_int), parameter, public :: NNG_PIPE_EV_ADD_PRE  = 1
    integer(c_int), parameter, public :: NNG_PIPE_EV_ADD_POST = 2
    integer(c_int), parameter, public :: NNG_PIPE_EV_REM_POST = 3
    integer(c_int), parameter, public :: NNG_PIPE_EV_NUM      = 4

    ! enum nng_log_level
    integer(c_int), parameter, public :: NNG_LOG_LEVEL_NONE   = 0 ! used for filters only, NNG suppresses these
    integer(c_int), parameter, public :: NNG_LOG_LEVEL_ERR    = 3
    integer(c_int), parameter, public :: NNG_LOG_LEVEL_WARN   = 4
    integer(c_int), parameter, public :: NNG_LOG_LEVEL_NOTICE = 5
    integer(c_int), parameter, public :: NNG_LOG_LEVEL_INFO   = 6
    integer(c_int), parameter, public :: NNG_LOG_LEVEL_DEBUG  = 7

    ! enum nng_log_facility
    integer(c_int), parameter, public :: NNG_LOG_FACILITY_USER   = 1
    integer(c_int), parameter, public :: NNG_LOG_FACILITY_DAEMON = 3
    integer(c_int), parameter, public :: NNG_LOG_FACILITY_AUTH   = 10 ! actually AUTHPRIV for sensitive logs
    integer(c_int), parameter, public :: NNG_LOG_FACILITY_LOCAL0 = 16
    integer(c_int), parameter, public :: NNG_LOG_FACILITY_LOCAL1 = 17
    integer(c_int), parameter, public :: NNG_LOG_FACILITY_LOCAL2 = 18
    integer(c_int), parameter, public :: NNG_LOG_FACILITY_LOCAL3 = 19
    integer(c_int), parameter, public :: NNG_LOG_FACILITY_LOCAL4 = 20
    integer(c_int), parameter, public :: NNG_LOG_FACILITY_LOCAL5 = 21
    integer(c_int), parameter, public :: NNG_LOG_FACILITY_LOCAL6 = 22
    integer(c_int), parameter, public :: NNG_LOG_FACILITY_LOCAL7 = 23

    ! enum nng_unit_enum
    integer(c_int), parameter, public :: NNG_UNIT_NONE     = 0 ! No special units.
    integer(c_int), parameter, public :: NNG_UNIT_BYTES    = 1 ! Bytes, e.g. bytes sent, etc.
    integer(c_int), parameter, public :: NNG_UNIT_MESSAGES = 2 ! Messages, one per message.
    integer(c_int), parameter, public :: NNG_UNIT_MILLIS   = 3 ! Milliseconds.
    integer(c_int), parameter, public :: NNG_UNIT_EVENTS   = 4 ! Some other type of event.

    ! enum nng_errno_enum
    integer(c_int), parameter, public :: NNG_EINTR        = 1
    integer(c_int), parameter, public :: NNG_ENOMEM       = 2
    integer(c_int), parameter, public :: NNG_EINVAL       = 3
    integer(c_int), parameter, public :: NNG_EBUSY        = 4
    integer(c_int), parameter, public :: NNG_ETIMEDOUT    = 5
    integer(c_int), parameter, public :: NNG_ECONNREFUSED = 6
    integer(c_int), parameter, public :: NNG_ECLOSED      = 7
    integer(c_int), parameter, public :: NNG_EAGAIN       = 8
    integer(c_int), parameter, public :: NNG_ENOTSUP      = 9
    integer(c_int), parameter, public :: NNG_EADDRINUSE   = 10
    integer(c_int), parameter, public :: NNG_ESTATE       = 11
    integer(c_int), parameter, public :: NNG_ENOENT       = 12
    integer(c_int), parameter, public :: NNG_EPROTO       = 13
    integer(c_int), parameter, public :: NNG_EUNREACHABLE = 14
    integer(c_int), parameter, public :: NNG_EADDRINVAL   = 15
    integer(c_int), parameter, public :: NNG_EPERM        = 16
    integer(c_int), parameter, public :: NNG_EMSGSIZE     = 17
    integer(c_int), parameter, public :: NNG_ECONNABORTED = 18
    integer(c_int), parameter, public :: NNG_ECONNRESET   = 19
    integer(c_int), parameter, public :: NNG_ECANCELED    = 20
    integer(c_int), parameter, public :: NNG_ENOFILES     = 21
    integer(c_int), parameter, public :: NNG_ENOSPC       = 22
    integer(c_int), parameter, public :: NNG_EEXIST       = 23
    integer(c_int), parameter, public :: NNG_EREADONLY    = 24
    integer(c_int), parameter, public :: NNG_EWRITEONLY   = 25
    integer(c_int), parameter, public :: NNG_ECRYPTO      = 26
    integer(c_int), parameter, public :: NNG_EPEERAUTH    = 27
    integer(c_int), parameter, public :: NNG_ENOARG       = 28
    integer(c_int), parameter, public :: NNG_EAMBIGUOUS   = 29
    integer(c_int), parameter, public :: NNG_EBADTYPE     = 30
    integer(c_int), parameter, public :: NNG_ECONNSHUT    = 31
    integer(c_int), parameter, public :: NNG_EINTERNAL    = 1000
    integer(c_int), parameter, public :: NNG_ESYSERR      = int(z'10000000')
    integer(c_int), parameter, public :: NNG_ETRANERR     = int(z'20000000')

    ! enum nng_stat_type_enum
    integer(c_int), parameter, public :: NNG_STAT_TYPE_SCOPE   = 0 ! Stat is for scoping, and carries no value.
    integer(c_int), parameter, public :: NNG_STAT_TYPE_LEVEL   = 1 ! Numeric "absolute" value, diffs meaningless.
    integer(c_int), parameter, public :: NNG_STAT_TYPE_COUNTER = 2 ! Incrementing value (diffs are meaningful).
    integer(c_int), parameter, public :: NNG_STAT_TYPE_STRING  = 3 ! Value is a string.
    integer(c_int), parameter, public :: NNG_STAT_TYPE_BOOLEAN = 4 ! Value is a boolean.
    integer(c_int), parameter, public :: NNG_STAT_TYPE_ID      = 5 ! Value is a numeric ID.

    ! enum nng_tls_mode
    integer(c_int), parameter, public :: NNG_TLS_MODE_CLIENT = 0
    integer(c_int), parameter, public :: NNG_TLS_MODE_SERVER = 1

    ! enum nng_tls_auth_mode
    integer(c_int), parameter, public :: NNG_TLS_AUTH_MODE_NONE     = 0 ! No verification is performed.
    integer(c_int), parameter, public :: NNG_TLS_AUTH_MODE_OPTIONAL = 1 ! Verify cert if presented.
    integer(c_int), parameter, public :: NNG_TLS_AUTH_MODE_REQUIRED = 2 ! Verify cert, close if invalid.

    ! enum nng_tls_version
    integer(c_int), parameter, public :: NNG_TLS_1_2 = int(z'303')
    integer(c_int), parameter, public :: NNG_TLS_1_3 = int(z'304')

    character(*), parameter, public :: NNG_OPT_BOUND_PORT          = 'bound-port'           // c_null_char
    character(*), parameter, public :: NNG_OPT_IPC_PERMISSIONS     = 'ipc:permissions'      // c_null_char
    character(*), parameter, public :: NNG_OPT_LISTEN_FD           = 'listen-fd'            // c_null_char
    character(*), parameter, public :: NNG_OPT_LOCADDR             = 'local-address'        // c_null_char
    character(*), parameter, public :: NNG_OPT_MAXTTL              = 'ttl-max'              // c_null_char
    character(*), parameter, public :: NNG_OPT_PAIR1_POLY          = 'pair1:polyamorous'    // c_null_char
    character(*), parameter, public :: NNG_OPT_PEER_GID            = 'ipc:peer-gid'         // c_null_char
    character(*), parameter, public :: NNG_OPT_PEER_PID            = 'ipc:peer-pid'         // c_null_char
    character(*), parameter, public :: NNG_OPT_PEER_UID            = 'ipc:peer-uid'         // c_null_char
    character(*), parameter, public :: NNG_OPT_PEER_ZONEID         = 'ipc:peer-zoneid'      // c_null_char
    character(*), parameter, public :: NNG_OPT_RECONNMAXT          = 'reconnect-time-max'   // c_null_char
    character(*), parameter, public :: NNG_OPT_RECONNMINT          = 'reconnect-time-min'   // c_null_char
    character(*), parameter, public :: NNG_OPT_RECVBUF             = 'recv-buffer'          // c_null_char
    character(*), parameter, public :: NNG_OPT_RECVMAXSZ           = 'recv-size-max'        // c_null_char
    character(*), parameter, public :: NNG_OPT_RECVTIMEO           = 'recv-timeout'         // c_null_char
    character(*), parameter, public :: NNG_OPT_REQ_RESENDTICK      = 'req:resend-tick'      // c_null_char
    character(*), parameter, public :: NNG_OPT_REQ_RESENDTIME      = 'req:resend-time'      // c_null_char
    character(*), parameter, public :: NNG_OPT_SENDBUF             = 'send-buffer'          // c_null_char
    character(*), parameter, public :: NNG_OPT_SENDTIMEO           = 'send-timeout'         // c_null_char
    character(*), parameter, public :: NNG_OPT_SOCKET_FD           = 'socket:fd'            // c_null_char
    character(*), parameter, public :: NNG_OPT_SUB_PREFNEW         = 'sub:prefnew'          // c_null_char
    character(*), parameter, public :: NNG_OPT_SURVEYOR_SURVEYTIME = 'surveyor:survey-time' // c_null_char
    character(*), parameter, public :: NNG_OPT_TCP_KEEPALIVE       = 'tcp-keepalive'        // c_null_char
    character(*), parameter, public :: NNG_OPT_TCP_NODELAY         = 'tcp-nodelay'          // c_null_char
    character(*), parameter, public :: NNG_OPT_TLS_PEER_CN         = 'tls-peer-cn'          // c_null_char
    character(*), parameter, public :: NNG_OPT_TLS_VERIFIED        = 'tls-verified'         // c_null_char
    character(*), parameter, public :: NNG_OPT_UDP_COPY_MAX        = 'udp:copy-max'         // c_null_char
    character(*), parameter, public :: NNG_OPT_WS_HEADER           = 'ws:header:'           // c_null_char
    character(*), parameter, public :: NNG_OPT_WS_HEADER_KEY       = 'ws:hdr-key'           // c_null_char
    character(*), parameter, public :: NNG_OPT_WS_HEADER_NEXT      = 'ws:hdr-next'          // c_null_char
    character(*), parameter, public :: NNG_OPT_WS_HEADER_RESET     = 'ws:hdr-reset'         // c_null_char
    character(*), parameter, public :: NNG_OPT_WS_HEADER_VALUE     = 'ws:hdr-val'           // c_null_char
    character(*), parameter, public :: NNG_OPT_WS_PROTOCOL         = 'ws:protocol'          // c_null_char
    character(*), parameter, public :: NNG_OPT_WS_RECVMAXFRAME     = 'ws:rxframe-max'       // c_null_char
    character(*), parameter, public :: NNG_OPT_WS_RECV_TEXT        = 'ws:recv-text'         // c_null_char
    character(*), parameter, public :: NNG_OPT_WS_REQUEST_URI      = 'ws:request-uri'       // c_null_char
    character(*), parameter, public :: NNG_OPT_WS_SENDMAXFRAME     = 'ws:txframe-max'       // c_null_char
    character(*), parameter, public :: NNG_OPT_WS_SEND_TEXT        = 'ws:send-text'         // c_null_char

    character(*), parameter, public :: NNG_OPT_IPC_PEER_GID        = NNG_OPT_PEER_GID
    character(*), parameter, public :: NNG_OPT_IPC_PEER_PID        = NNG_OPT_PEER_PID
    character(*), parameter, public :: NNG_OPT_IPC_PEER_UID        = NNG_OPT_PEER_UID
    character(*), parameter, public :: NNG_OPT_IPC_PEER_ZONEID     = NNG_OPT_PEER_ZONEID

    ! struct nng_ctx
    type, bind(c), public :: nng_ctx
        integer(c_uint32_t) :: id = 0
    end type nng_ctx

    ! struct nng_dialer
    type, bind(c), public :: nng_dialer
        integer(c_uint32_t) :: id = 0
    end type nng_dialer

    ! struct nng_init_params
    type, bind(c), public :: nng_init_params
        integer(c_int16_t) :: num_task_threads     = 0
        integer(c_int16_t) :: max_task_threads     = 0
        integer(c_int16_t) :: num_expire_threads   = 0
        integer(c_int16_t) :: max_expire_threads   = 0
        integer(c_int16_t) :: num_poller_threads   = 0
        integer(c_int16_t) :: max_poller_threads   = 0
        integer(c_int16_t) :: num_resolver_threads = 0
    end type nng_init_params

    ! struct nng_iov
    type, bind(c), public :: nng_iov
        type(c_ptr)       :: iov_buf = c_null_ptr
        integer(c_size_t) :: iov_len = 0
    end type nng_iov

    ! struct nng_listener
    type, bind(c), public :: nng_listener
        integer(c_uint32_t) :: id = 0
    end type nng_listener

    ! struct nng_pipe
    type, bind(c), public :: nng_pipe
        integer(c_uint32_t) :: id = 0
    end type nng_pipe

    ! struct nng_socket
    type, bind(c), public :: nng_socket
        integer(c_uint32_t) :: id = 0
    end type nng_socket

    public :: nng_aio_cancelfn
    public :: nng_logger
    public :: nng_pipe_cb

    abstract interface
        ! void (*nng_aio_cancelfn)(nng_aio *aio, void *arg, int error)
        subroutine nng_aio_cancelfn(aio, arg, error) bind(c)
            import :: c_int, c_ptr
            implicit none
            type(c_ptr),    intent(in), value :: aio
            type(c_ptr),    intent(in), value :: arg
            integer(c_int), intent(in), value :: error
        end subroutine nng_aio_cancelfn

        ! void (*nng_logger)(nng_log_level level, nng_log_facility facility, const char *msgid, const char *msg)
        subroutine nng_logger(level, facility, msgid, msg) bind(c)
            import :: c_char, c_int
            implicit none
            integer(c_int),    intent(in), value :: level
            integer(c_int),    intent(in), value :: facility
            character(c_char), intent(in)        :: msgid
            character(c_char), intent(in)        :: msg
        end subroutine nng_logger

        ! void (*nng_pipe_cb)(nng_pipe pipe, nng_pipe_ev ev, void *arg)
        subroutine nng_pipe_cb(pipe, ev, arg) bind(c)
            import :: c_int, c_ptr, nng_pipe
            implicit none
            type(nng_pipe), intent(in), value :: pipe
            integer(c_int), intent(in), value :: ev
            type(c_ptr),    intent(in), value :: arg
        end subroutine nng_pipe_cb
    end interface

    public :: nng_aio_abort
    public :: nng_aio_alloc
    public :: nng_aio_busy
    public :: nng_aio_cancel
    public :: nng_aio_count
    public :: nng_aio_finish
    public :: nng_aio_free
    public :: nng_aio_free_
    public :: nng_aio_get_input
    public :: nng_aio_get_msg
    public :: nng_aio_get_output
    public :: nng_aio_reap
    public :: nng_aio_reset
    public :: nng_aio_result
    public :: nng_aio_set_expire
    public :: nng_aio_set_input
    public :: nng_aio_set_iov
    public :: nng_aio_set_msg
    public :: nng_aio_set_output
    public :: nng_aio_set_timeout
    public :: nng_aio_start
    public :: nng_aio_stop
    public :: nng_aio_wait
    public :: nng_alloc
    public :: nng_bus0_open
    public :: nng_bus0_open_raw
    public :: nng_clock
    public :: nng_ctx_close
    public :: nng_ctx_get_bool
    public :: nng_ctx_get_int
    public :: nng_ctx_get_ms
    public :: nng_ctx_get_size
    public :: nng_ctx_id
    public :: nng_ctx_open
    public :: nng_ctx_recv
    public :: nng_ctx_recvmsg
    public :: nng_ctx_send
    public :: nng_ctx_sendmsg
    public :: nng_ctx_set_bool
    public :: nng_ctx_set_int
    public :: nng_ctx_set_ms
    public :: nng_ctx_set_size
    public :: nng_cv_alloc
    public :: nng_cv_free
    public :: nng_cv_free_
    public :: nng_cv_until
    public :: nng_cv_wait
    public :: nng_cv_wake
    public :: nng_cv_wake1
    public :: nng_device
    public :: nng_device_aio
    public :: nng_dial
    public :: nng_dial_url
    public :: nng_dialer_close
    public :: nng_dialer_create
    public :: nng_dialer_create_url
    public :: nng_dialer_get_bool
    public :: nng_dialer_get_int
    public :: nng_dialer_get_ms
    public :: nng_dialer_get_size
    public :: nng_dialer_get_string
    public :: nng_dialer_get_tls
    public :: nng_dialer_get_uint64
    public :: nng_dialer_get_url
    public :: nng_dialer_id
    public :: nng_dialer_set_addr
    public :: nng_dialer_set_bool
    public :: nng_dialer_set_int
    public :: nng_dialer_set_ms
    public :: nng_dialer_set_size
    public :: nng_dialer_set_string
    public :: nng_dialer_set_tls
    public :: nng_dialer_set_uint64
    public :: nng_dialer_start
    public :: nng_dialer_start_aio
    public :: nng_fini
    public :: nng_free
    public :: nng_free_
    public :: nng_id_alloc
    public :: nng_id_get
    public :: nng_id_map_alloc
    public :: nng_id_map_free
    public :: nng_id_map_free_
    public :: nng_id_remove
    public :: nng_id_set
    public :: nng_id_visit
    public :: nng_init
    public :: nng_listen
    public :: nng_listen_url
    public :: nng_listener_close
    public :: nng_listener_create
    public :: nng_listener_create_url
    public :: nng_listener_get_bool
    public :: nng_listener_get_int
    public :: nng_listener_get_ms
    public :: nng_listener_get_size
    public :: nng_listener_get_string
    public :: nng_listener_get_tls
    public :: nng_listener_get_uint64
    public :: nng_listener_get_url
    public :: nng_listener_id
    public :: nng_listener_set_bool
    public :: nng_listener_set_int
    public :: nng_listener_set_ms
    public :: nng_listener_set_security_descriptor
    public :: nng_listener_set_size
    public :: nng_listener_set_string
    public :: nng_listener_set_tls
    public :: nng_listener_set_uint64
    public :: nng_listener_start
    public :: nng_log_auth
    public :: nng_log_debug
    public :: nng_log_err
    public :: nng_log_get_level
    public :: nng_log_info
    public :: nng_log_notice
    public :: nng_log_set_facility
    public :: nng_log_set_level
    public :: nng_log_set_logger
    public :: nng_log_warn
    public :: nng_msg_alloc
    public :: nng_msg_append
    public :: nng_msg_append_u16
    public :: nng_msg_append_u32
    public :: nng_msg_append_u64
    public :: nng_msg_body
    public :: nng_msg_capacity
    public :: nng_msg_chop
    public :: nng_msg_chop_u16
    public :: nng_msg_chop_u32
    public :: nng_msg_chop_u64
    public :: nng_msg_clear
    public :: nng_msg_dup
    public :: nng_msg_free
    public :: nng_msg_free_
    public :: nng_msg_get_pipe
    public :: nng_msg_header
    public :: nng_msg_header_append
    public :: nng_msg_header_append_u16
    public :: nng_msg_header_append_u32
    public :: nng_msg_header_append_u64
    public :: nng_msg_header_chop
    public :: nng_msg_header_chop_u16
    public :: nng_msg_header_chop_u32
    public :: nng_msg_header_chop_u64
    public :: nng_msg_header_clear
    public :: nng_msg_header_insert
    public :: nng_msg_header_insert_u16
    public :: nng_msg_header_insert_u32
    public :: nng_msg_header_insert_u64
    public :: nng_msg_header_len
    public :: nng_msg_header_trim
    public :: nng_msg_header_trim_u16
    public :: nng_msg_header_trim_u32
    public :: nng_msg_header_trim_u64
    public :: nng_msg_insert
    public :: nng_msg_insert_u16
    public :: nng_msg_insert_u32
    public :: nng_msg_insert_u64
    public :: nng_msg_len
    public :: nng_msg_realloc
    public :: nng_msg_reserve
    public :: nng_msg_set_pipe
    public :: nng_msg_trim
    public :: nng_msg_trim_u16
    public :: nng_msg_trim_u32
    public :: nng_msg_trim_u64
    public :: nng_msleep
    public :: nng_mtx_alloc
    public :: nng_mtx_free
    public :: nng_mtx_free_
    public :: nng_mtx_lock
    public :: nng_mtx_unlock
    public :: nng_null_logger
    public :: nng_pair0_open
    public :: nng_pair0_open_raw
    public :: nng_pair1_open
    public :: nng_pair1_open_poly
    public :: nng_pair1_open_raw
    public :: nng_pipe_close
    public :: nng_pipe_dialer
    public :: nng_pipe_get_bool
    public :: nng_pipe_get_int
    public :: nng_pipe_get_ms
    public :: nng_pipe_get_size
    public :: nng_pipe_get_strcpy
    public :: nng_pipe_get_strdup
    public :: nng_pipe_get_string
    public :: nng_pipe_get_strlen
    public :: nng_pipe_id
    public :: nng_pipe_listener
    public :: nng_pipe_notify
    public :: nng_pipe_peer_addr
    public :: nng_pipe_peer_cert
    public :: nng_pipe_self_addr
    public :: nng_pipe_socket
    public :: nng_pub0_open
    public :: nng_pub0_open_raw
    public :: nng_pull0_open
    public :: nng_pull0_open_raw
    public :: nng_push0_open
    public :: nng_push0_open_raw
    public :: nng_random
    public :: nng_recv
    public :: nng_recvmsg
    public :: nng_rep0_open
    public :: nng_rep0_open_raw
    public :: nng_req0_open
    public :: nng_req0_open_raw
    public :: nng_respondent0_open
    public :: nng_respondent0_open_raw
    public :: nng_send
    public :: nng_sendmsg
    public :: nng_sleep_aio
    public :: nng_sockaddr_equal
    public :: nng_sockaddr_hash
    public :: nng_sockaddr_port
    public :: nng_socket_close
    public :: nng_socket_get_bool
    public :: nng_socket_get_int
    public :: nng_socket_get_ms
    public :: nng_socket_get_recv_poll_fd
    public :: nng_socket_get_send_poll_fd
    public :: nng_socket_get_size
    public :: nng_socket_id
    public :: nng_socket_pair
    public :: nng_socket_peer_id
    public :: nng_socket_peer_name
    public :: nng_socket_proto_id
    public :: nng_socket_proto_name
    public :: nng_socket_raw
    public :: nng_socket_recv
    public :: nng_socket_send
    public :: nng_socket_set_bool
    public :: nng_socket_set_int
    public :: nng_socket_set_ms
    public :: nng_socket_set_size
    public :: nng_stat_bool
    public :: nng_stat_child
    public :: nng_stat_desc
    public :: nng_stat_desc_
    public :: nng_stat_find
    public :: nng_stat_find_dialer
    public :: nng_stat_find_listener
    public :: nng_stat_find_socket
    public :: nng_stat_name
    public :: nng_stat_name_
    public :: nng_stat_next
    public :: nng_stat_string
    public :: nng_stat_string_
    public :: nng_stat_timestamp
    public :: nng_stat_type
    public :: nng_stat_unit
    public :: nng_stat_value
    public :: nng_stats_dump
    public :: nng_stats_free
    public :: nng_stats_free_
    public :: nng_stats_get
    public :: nng_stderr_logger
    public :: nng_str_sockaddr
    public :: nng_str_sockaddr_
    public :: nng_strdup
    public :: nng_stream_close
    public :: nng_stream_dialer_alloc
    public :: nng_stream_dialer_alloc_url
    public :: nng_stream_dialer_close
    public :: nng_stream_dialer_dial
    public :: nng_stream_dialer_free
    public :: nng_stream_dialer_free_
    public :: nng_stream_dialer_get_bool
    public :: nng_stream_dialer_get_int
    public :: nng_stream_dialer_get_ms
    public :: nng_stream_dialer_get_size
    public :: nng_stream_dialer_get_string
    public :: nng_stream_dialer_get_tls
    public :: nng_stream_dialer_set_addr
    public :: nng_stream_dialer_set_bool
    public :: nng_stream_dialer_set_int
    public :: nng_stream_dialer_set_ms
    public :: nng_stream_dialer_set_size
    public :: nng_stream_dialer_set_string
    public :: nng_stream_dialer_set_tls
    public :: nng_stream_dialer_stop
    public :: nng_stream_free
    public :: nng_stream_free_
    public :: nng_stream_get_bool
    public :: nng_stream_get_int
    public :: nng_stream_get_ms
    public :: nng_stream_get_size
    public :: nng_stream_get_string
    public :: nng_stream_listener_accept
    public :: nng_stream_listener_alloc
    public :: nng_stream_listener_alloc_url
    public :: nng_stream_listener_close
    public :: nng_stream_listener_free
    public :: nng_stream_listener_free_
    public :: nng_stream_listener_get_bool
    public :: nng_stream_listener_get_int
    public :: nng_stream_listener_get_ms
    public :: nng_stream_listener_get_size
    public :: nng_stream_listener_get_string
    public :: nng_stream_listener_get_tls
    public :: nng_stream_listener_listen
    public :: nng_stream_listener_set_addr
    public :: nng_stream_listener_set_bool
    public :: nng_stream_listener_set_int
    public :: nng_stream_listener_set_ms
    public :: nng_stream_listener_set_security_descriptor
    public :: nng_stream_listener_set_size
    public :: nng_stream_listener_set_string
    public :: nng_stream_listener_set_tls
    public :: nng_stream_listener_stop
    public :: nng_stream_peer_addr
    public :: nng_stream_peer_cert
    public :: nng_stream_recv
    public :: nng_stream_self_addr
    public :: nng_stream_send
    public :: nng_stream_stop
    public :: nng_strerror
    public :: nng_strerror_
    public :: nng_strfree
    public :: nng_strfree_
    public :: nng_sub0_ctx_subscribe
    public :: nng_sub0_ctx_unsubscribe
    public :: nng_sub0_open
    public :: nng_sub0_open_raw
    public :: nng_sub0_socket_subscribe
    public :: nng_sub0_socket_unsubscribe
    public :: nng_surveyor0_open
    public :: nng_surveyor0_open_raw
    public :: nng_system_logger
    public :: nng_thread_create
    public :: nng_thread_destroy
    public :: nng_thread_set_name
    public :: nng_tls_cert_der
    public :: nng_tls_cert_issuer
    public :: nng_tls_cert_next_alt
    public :: nng_tls_cert_not_after
    public :: nng_tls_cert_not_before
    public :: nng_tls_cert_parse_der
    public :: nng_tls_cert_parse_pem
    public :: nng_tls_cert_serial_number
    public :: nng_tls_cert_subject
    public :: nng_tls_cert_subject_cn
    public :: nng_tls_config_alloc
    public :: nng_tls_config_auth_mode
    public :: nng_tls_config_ca_chain
    public :: nng_tls_config_ca_file
    public :: nng_tls_config_cert_key_file
    public :: nng_tls_config_free
    public :: nng_tls_config_free_
    public :: nng_tls_config_hold
    public :: nng_tls_config_key
    public :: nng_tls_config_own_cert
    public :: nng_tls_config_pass
    public :: nng_tls_config_psk
    public :: nng_tls_config_server_name
    public :: nng_tls_config_version
    public :: nng_tls_engine_description
    public :: nng_tls_engine_fips_mode
    public :: nng_tls_engine_name
    public :: nng_udp_close
    public :: nng_udp_multicast_membership
    public :: nng_udp_open
    public :: nng_udp_recv
    public :: nng_udp_send
    public :: nng_udp_sockname
    public :: nng_udp_stop
    public :: nng_url_clone
    public :: nng_url_fragment
    public :: nng_url_free
    public :: nng_url_free_
    public :: nng_url_hostname
    public :: nng_url_parse
    public :: nng_url_path
    public :: nng_url_port
    public :: nng_url_query
    public :: nng_url_resolve_port
    public :: nng_url_scheme
    public :: nng_url_sprintf
    public :: nng_url_userinfo
    public :: nng_version
    public :: nng_version_

    interface
        ! void nng_aio_abort(nng_aio *aio, nng_err err)
        subroutine nng_aio_abort(aio, err) bind(c, name='nng_aio_abort')
            import :: c_ptr, nng_err
            implicit none
            type(c_ptr),      intent(in), value :: aio
            integer(nng_err), intent(in), value :: err
        end subroutine nng_aio_abort

        ! int nng_aio_alloc(nng_aio **aiop, void (*cb)(void *), void *arg)
        function nng_aio_alloc(aiop, cb, arg) bind(c, name='nng_aio_alloc')
            import :: c_int, c_funptr, c_ptr
            implicit none
            type(c_ptr),    intent(out)       :: aiop
            type(c_funptr), intent(in), value :: cb
            type(c_ptr),    intent(in), value :: arg
            integer(c_int)                    :: nng_aio_alloc
        end function nng_aio_alloc

        ! bool nng_aio_busy(nng_aio *aio)
        function nng_aio_busy(aio) bind(c, name='nng_aio_busy')
            import :: c_bool, c_ptr
            implicit none
            type(c_ptr), intent(in), value :: aio
            logical(c_bool)                :: nng_aio_busy
        end function nng_aio_busy

        ! void nng_aio_cancel(nng_aio *aio)
        subroutine nng_aio_cancel(aio) bind(c, name='nng_aio_cancel')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: aio
        end subroutine nng_aio_cancel

        ! size_t nng_aio_count(nng_aio *aio)
        function nng_aio_count(aio) bind(c, name='nng_aio_count')
            import :: c_ptr, c_size_t
            implicit none
            type(c_ptr), intent(in), value :: aio
            integer(c_size_t)              :: nng_aio_count
        end function nng_aio_count

        ! void nng_aio_finish(nng_aio *aio, nng_err err)
        subroutine nng_aio_finish(aio, err) bind(c, name='nng_aio_finish')
            import :: c_ptr, nng_err
            implicit none
            type(c_ptr),      intent(in), value :: aio
            integer(nng_err), intent(in), value :: err
        end subroutine nng_aio_finish

        ! void nng_aio_free(nng_aio *aio)
        subroutine nng_aio_free_(aio) bind(c, name='nng_aio_free')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: aio
        end subroutine nng_aio_free_

        ! void *nng_aio_get_input(nng_aio *aio, unsigned index)
        function nng_aio_get_input(aio, index) bind(c, name='nng_aio_get_input')
            import :: c_ptr, c_unsigned
            implicit none
            type(c_ptr),         intent(in), value :: aio
            integer(c_unsigned), intent(in), value :: index
            type(c_ptr) :: nng_aio_get_input
        end function nng_aio_get_input

        ! nng_msg *nng_aio_get_msg(nng_aio *aio)
        function nng_aio_get_msg(aio) bind(c, name='nng_aio_get_msg')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: aio
            type(c_ptr)                    :: nng_aio_get_msg
        end function nng_aio_get_msg

        ! void *nng_aio_get_output(nng_aio *aio, unsigned index)
        function nng_aio_get_output(aio, index) bind(c, name='nng_aio_get_output')
            import :: c_ptr, c_unsigned
            implicit none
            type(c_ptr),         intent(in), value :: aio
            integer(c_unsigned), intent(in), value :: index
            type(c_ptr)                            :: nng_aio_get_output
        end function nng_aio_get_output

        ! void nng_aio_reap(nng_aio *aio)
        subroutine nng_aio_reap(aio) bind(c, name='nng_aio_reap')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: aio
        end subroutine nng_aio_reap

        ! void nng_aio_reset(nng_aio *aio)
        subroutine nng_aio_reset(aio) bind(c, name='nng_aio_reset')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: aio
        end subroutine nng_aio_reset

        ! nng_err nng_aio_result(nng_aio *aio)
        function nng_aio_result(aio) bind(c, name='nng_aio_result')
            import :: c_ptr, nng_err
            implicit none
            type(c_ptr), intent(in), value :: aio
            integer(nng_err)               :: nng_aio_result
        end function nng_aio_result

        ! void nng_aio_set_expire(nng_aio *aio, nng_time when)
        subroutine nng_aio_set_expire(aio, when) bind(c, name='nng_aio_set_expire')
            import :: c_ptr, nng_time
            implicit none
            type(c_ptr),       intent(in), value :: aio
            integer(nng_time), intent(in), value :: when
        end subroutine nng_aio_set_expire

        ! int nng_aio_set_input(nng_aio *aio, unsigned index, void *data)
        function nng_aio_set_input(aio, index, data) bind(c, name='nng_aio_set_input')
            import :: c_int, c_ptr, c_unsigned
            implicit none
            type(c_ptr),         intent(in), value :: aio
            integer(c_unsigned), intent(in), value :: index
            type(c_ptr),         intent(in), value :: data
            integer(c_int)                         :: nng_aio_set_input
        end function nng_aio_set_input

        ! int nng_aio_set_iov(nng_aio *aio, unsigned niov, const nng_iov *iov)
        function nng_aio_set_iov(aio, niov, iov) bind(c, name='nng_aio_set_iov')
            import :: c_int, c_ptr, c_unsigned, nng_iov
            implicit none
            type(c_ptr),         intent(in), value :: aio
            integer(c_unsigned), intent(in), value :: niov
            type(nng_iov),       intent(in)        :: iov(*)
            integer(c_int)                         :: nng_aio_set_iov
        end function nng_aio_set_iov

        ! void nng_aio_set_msg(nng_aio *aio, nng_msg *msg)
        subroutine nng_aio_set_msg(aio, msg) bind(c, name='nng_aio_set_msg')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: aio
            type(c_ptr), intent(in), value :: msg
        end subroutine nng_aio_set_msg

        ! void nng_aio_set_output(nng_aio *aio, unsigned index, void *data)
        subroutine nng_aio_set_output(aio, index, data) bind(c, name='nng_aio_set_output')
            import :: c_ptr, c_unsigned
            implicit none
            type(c_ptr),         intent(in), value :: aio
            integer(c_unsigned), intent(in), value :: index
            type(c_ptr),         intent(in), value :: data
        end subroutine nng_aio_set_output

        ! void nng_aio_set_timeout(nng_aio *aio, nng_duration when)
        subroutine nng_aio_set_timeout(aio, when) bind(c, name='nng_aio_set_timeout')
            import :: c_ptr, nng_duration
            implicit none
            type(c_ptr),           intent(in), value :: aio
            integer(nng_duration), intent(in), value :: when
        end subroutine nng_aio_set_timeout

        ! bool nng_aio_start(nng_aio *aio, nng_aio_cancelfn fn, void *arg)
        function nng_aio_start(aio, fn, arg) bind(c, name='nng_aio_start')
            import :: c_bool, c_funptr, c_ptr
            implicit none
            type(c_ptr),    intent(in), value :: aio
            type(c_funptr), intent(in), value :: fn
            type(c_ptr),    intent(in), value :: arg
            logical(c_bool)                   :: nng_aio_start
        end function nng_aio_start

        ! void nng_aio_stop(nng_aio *aio)
        subroutine nng_aio_stop(aio) bind(c, name='nng_aio_stop')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: aio
        end subroutine nng_aio_stop

        ! void nng_aio_wait(nng_aio *aio)
        subroutine nng_aio_wait(aio) bind(c, name='nng_aio_wait')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: aio
        end subroutine nng_aio_wait

        ! void *nng_alloc(size_t sz)
        function nng_alloc(sz) bind(c, name='nng_alloc')
            import :: c_ptr, c_size_t
            implicit none
            integer(c_size_t), intent(in), value :: sz
            type(c_ptr)                          :: nng_alloc
        end function nng_alloc

        ! int nng_bus0_open(nng_socket *s)
        function nng_bus0_open(s) bind(c, name='nng_bus0_open')
            import :: c_int, nng_socket
            implicit none
            type(nng_socket), intent(out) :: s
            integer(c_int)                :: nng_bus0_open
        end function nng_bus0_open

        ! int nng_bus0_open_raw(nng_socket *s)
        function nng_bus0_open_raw(s) bind(c, name='nng_bus0_open_raw')
            import :: c_int, nng_socket
            implicit none
            type(nng_socket), intent(out) :: s
            integer(c_int)                :: nng_bus0_open_raw
        end function nng_bus0_open_raw

        ! nng_time nng_clock(void)
        function nng_clock() bind(c, name='nng_clock')
            import :: nng_time
            implicit none
            integer(nng_time) :: nng_clock
        end function nng_clock

        ! int nng_ctx_close(nng_ctx c)
        function nng_ctx_close(c) bind(c, name='nng_ctx_close')
            import :: c_int, nng_ctx
            implicit none
            type(nng_ctx), intent(in), value :: c
            integer(c_int)                   :: nng_ctx_close
        end function nng_ctx_close

        ! int nng_ctx_get_bool(nng_ctx c, const char *n, bool *v)
        function nng_ctx_get_bool(c, n, v) bind(c, name='nng_ctx_get_bool')
            import :: c_bool, c_char, c_int, nng_ctx
            implicit none
            type(nng_ctx),     intent(in), value :: c
            character(c_char), intent(in)        :: n
            logical(c_bool),   intent(out)       :: v
            integer(c_int)                       :: nng_ctx_get_bool
        end function nng_ctx_get_bool

        ! int nng_ctx_get_int(nng_ctx c, const char *n, int *v)
        function nng_ctx_get_int(c, n, v) bind(c, name='nng_ctx_get_int')
            import :: c_char, c_int, nng_ctx
            implicit none
            type(nng_ctx),     intent(in), value :: c
            character(c_char), intent(in)        :: n
            integer(c_int),    intent(out)       :: v
            integer(c_int)                       :: nng_ctx_get_int
        end function nng_ctx_get_int

        ! int nng_ctx_get_ms(nng_ctx c, const char *n, nng_duration *v)
        function nng_ctx_get_ms(c, n, v) bind(c, name='nng_ctx_get_ms')
            import :: c_char, c_int, nng_ctx, nng_duration
            implicit none
            type(nng_ctx),         intent(in), value :: c
            character(c_char),     intent(in)        :: n
            integer(nng_duration), intent(out)       :: v
            integer(c_int)                           :: nng_ctx_get_ms
        end function nng_ctx_get_ms

        ! int nng_ctx_get_size(nng_ctx c, const char *n, size_t *v)
        function nng_ctx_get_size(c, n, v) bind(c, name='nng_ctx_get_size')
            import :: c_char, c_int, c_size_t, nng_ctx
            implicit none
            type(nng_ctx),     intent(in), value :: c
            character(c_char), intent(in)        :: n
            integer(c_size_t), intent(out)       :: v
            integer(c_int)                       :: nng_ctx_get_size
        end function nng_ctx_get_size

        ! int nng_ctx_id(nng_ctx c)
        function nng_ctx_id(c) bind(c, name='nng_ctx_id')
            import :: c_int, nng_ctx
            implicit none
            type(nng_ctx), intent(in), value :: c
            integer(c_int)                   :: nng_ctx_id
        end function nng_ctx_id

        ! int nng_ctx_open(nng_ctx *cp, nng_socket s)
        function nng_ctx_open(cp, s) bind(c, name='nng_ctx_open')
            import :: c_int, nng_ctx, nng_socket
            implicit none
            type(nng_ctx),    intent(out)       :: cp
            type(nng_socket), intent(in), value :: s
            integer(c_int)                      :: nng_ctx_open
        end function nng_ctx_open

        ! void nng_ctx_recv(nng_ctx c, nng_aio *aio)
        subroutine nng_ctx_recv(c, aio) bind(c, name='nng_ctx_recv')
            import :: c_ptr, nng_ctx
            implicit none
            type(nng_ctx), intent(in), value :: c
            type(c_ptr),   intent(in), value :: aio
        end subroutine nng_ctx_recv

        ! int nng_ctx_recvmsg(nng_ctx c, nng_msg **msgp, int flags)
        function nng_ctx_recvmsg(c, msgp, flags) bind(c, name='nng_ctx_recvmsg')
            import :: c_int, c_ptr, nng_ctx
            implicit none
            type(nng_ctx),  intent(in), value :: c
            type(c_ptr),    intent(out)       :: msgp
            integer(c_int), intent(in), value :: flags
            integer(c_int)                    :: nng_ctx_recvmsg
        end function nng_ctx_recvmsg

        ! void nng_ctx_send(nng_ctx c, nng_aio *aio)
        subroutine nng_ctx_send(c, aio) bind(c, name='nng_ctx_send')
            import :: c_ptr, nng_ctx
            implicit none
            type(nng_ctx), intent(in), value :: c
            type(c_ptr),   intent(in), value :: aio
        end subroutine nng_ctx_send

        ! int nng_ctx_sendmsg(nng_ctx c, nng_msg *msg, int flags)
        function nng_ctx_sendmsg(c, msg, flags) bind(c, name='nng_ctx_sendmsg')
            import :: c_int, c_ptr, nng_ctx
            implicit none
            type(nng_ctx),  intent(in), value :: c
            type(c_ptr),    intent(in), value :: msg
            integer(c_int), intent(in), value :: flags
            integer(c_int)                    :: nng_ctx_sendmsg
        end function nng_ctx_sendmsg

        ! int nng_ctx_set_bool(nng_ctx c, const char *n, bool v)
        function nng_ctx_set_bool(c, n, v) bind(c, name='nng_ctx_set_bool')
            import :: c_bool, c_char, c_int, nng_ctx
            implicit none
            type(nng_ctx),     intent(in), value :: c
            character(c_char), intent(in)        :: n
            logical(c_bool),   intent(in), value :: v
            integer(c_int)                       :: nng_ctx_set_bool
        end function nng_ctx_set_bool

        ! int nng_ctx_set_int(nng_ctx c, const char *n, int v)
        function nng_ctx_set_int(c, n, v) bind(c, name='nng_ctx_set_int')
            import :: c_char, c_int, nng_ctx
            implicit none
            type(nng_ctx),     intent(in), value :: c
            character(c_char), intent(in)        :: n
            integer(c_int),    intent(in), value :: v
            integer(c_int)                       :: nng_ctx_set_int
        end function nng_ctx_set_int

        ! int nng_ctx_set_ms(nng_ctx c, const char *n, nng_duration v)
        function nng_ctx_set_ms(c, n, v) bind(c, name='nng_ctx_set_ms')
            import :: c_char, c_int, nng_ctx, nng_duration
            implicit none
            type(nng_ctx),         intent(in), value :: c
            character(c_char),     intent(in)        :: n
            integer(nng_duration), intent(in), value :: v
            integer(c_int)                           :: nng_ctx_set_ms
        end function nng_ctx_set_ms

        ! int nng_ctx_set_size(nng_ctx c, const char *n, size_t v)
        function nng_ctx_set_size(c, n, v) bind(c, name='nng_ctx_set_size')
            import :: c_char, c_int, c_size_t, nng_ctx
            implicit none
            type(nng_ctx),     intent(in), value :: c
            character(c_char), intent(in)        :: n
            integer(c_size_t), intent(in), value :: v
            integer(c_int)                       :: nng_ctx_set_size
        end function nng_ctx_set_size

        ! int nng_cv_alloc(nng_cv **cvp, nng_mtx *mtx)
        function nng_cv_alloc(cvp, mtx) bind(c, name='nng_cv_alloc')
            import :: c_int, c_ptr
            implicit none
            type(c_ptr), intent(out)       :: cvp
            type(c_ptr), intent(in), value :: mtx
            integer(c_int)                 :: nng_cv_alloc
        end function nng_cv_alloc

        ! void nng_cv_free(nng_cv *cv)
        subroutine nng_cv_free_(cv) bind(c, name='nng_cv_free')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: cv
        end subroutine nng_cv_free_

        ! int nng_cv_until(nng_cv *cv, nng_time when)
        function nng_cv_until(cv, when) bind(c, name='nng_cv_until')
            import :: c_int, c_ptr, nng_time
            implicit none
            type(c_ptr),       intent(in), value :: cv
            integer(nng_time), intent(in), value :: when
            integer(c_int)                       :: nng_cv_until
        end function nng_cv_until

        ! void nng_cv_wait(nng_cv *cv)
        subroutine nng_cv_wait(cv) bind(c, name='nng_cv_wait')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: cv
        end subroutine nng_cv_wait

        ! void nng_cv_wake(nng_cv *cv)
        subroutine nng_cv_wake(cv) bind(c, name='nng_cv_wake')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: cv
        end subroutine nng_cv_wake

        ! void nng_cv_wake1(nng_cv *cv)
        subroutine nng_cv_wake1(cv) bind(c, name='nng_cv_wake1')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: cv
        end subroutine nng_cv_wake1

        ! nng_err nng_device(nng_socket s, nng_socket s)
        function nng_device(s1, s2) bind(c, name='nng_device')
            import :: nng_err, nng_socket
            implicit none
            type(nng_socket), intent(in), value :: s1
            type(nng_socket), intent(in), value :: s2
            integer(nng_err)                    :: nng_device
        end function nng_device

        ! void nng_device_aio(nng_aio *aio, nng_socket s1, nng_socket s2)
        subroutine nng_device_aio(aio, s1, s2) bind(c, name='nng_device_aio')
            import :: c_ptr, nng_socket
            implicit none
            type(c_ptr),      intent(in), value :: aio
            type(nng_socket), intent(in), value :: s1
            type(nng_socket), intent(in), value :: s2
        end subroutine nng_device_aio

        ! int nng_dial(nng_socket s, const char *addr, nng_dialer *dp, int flags)
        function nng_dial(s, addr, dp, flags) bind(c, name='nng_dial')
            import :: c_char, c_int, nng_dialer, nng_socket
            implicit none
            type(nng_socket),  intent(in), value :: s
            character(c_char), intent(in)        :: addr
            type(nng_dialer),  intent(out)       :: dp
            integer(c_int),    intent(in), value :: flags
            integer(c_int)                       :: nng_dial
        end function nng_dial

        ! int nng_dial_url(nng_socket s, const nng_url *url, nng_dialer *dp, int flags)
        function nng_dial_url(s, url, dp, flags) bind(c, name='nng_dial_url')
            import :: c_int, c_ptr, nng_dialer, nng_socket
            implicit none
            type(nng_socket), intent(in), value :: s
            type(c_ptr),      intent(in), value :: url
            type(nng_dialer), intent(out)       :: dp
            integer(c_int),   intent(in), value :: flags
            integer(c_int)                      :: nng_dial_url
        end function nng_dial_url

        ! int nng_dialer_close(nng_dialer d)
        function nng_dialer_close(d) bind(c, name='nng_dialer_close')
            import :: c_int, nng_dialer
            implicit none
            type(nng_dialer), intent(in), value :: d
            integer(c_int)                      :: nng_dialer_close
        end function nng_dialer_close

        ! int nng_dialer_create(nng_dialer *dp, nng_socket s, const char *addr)
        function nng_dialer_create(dp, s, addr) bind(c, name='nng_dialer_create')
            import :: c_char, c_int, nng_dialer, nng_socket
            implicit none
            type(nng_dialer),  intent(out)       :: dp
            type(nng_socket),  intent(in), value :: s
            character(c_char), intent(in)        :: addr
            integer(c_int)                       :: nng_dialer_create
        end function nng_dialer_create

        ! int nng_dialer_create_url(nng_dialer *dp, nng_socket s, const nng_url *url)
        function nng_dialer_create_url(dp, s, url) bind(c, name='nng_dialer_create_url')
            import :: c_int, c_ptr, nng_dialer, nng_socket
            implicit none
            type(nng_dialer), intent(out)       :: dp
            type(nng_socket), intent(in), value :: s
            type(c_ptr),      intent(in), value :: url
            integer(c_int)                      :: nng_dialer_create_url
        end function nng_dialer_create_url

        ! int nng_dialer_get_bool(nng_dialer d, const char *n, bool *v)
        function nng_dialer_get_bool(d, n, v) bind(c, name='nng_dialer_get_bool')
            import :: c_bool, c_char, c_int, nng_dialer
            implicit none
            type(nng_dialer),  intent(in), value :: d
            character(c_char), intent(in)        :: n
            logical(c_bool),   intent(out)       :: v
            integer(c_int)                       :: nng_dialer_get_bool
        end function nng_dialer_get_bool

        ! int nng_dialer_get_int(nng_dialer d, const char *n, int *v)
        function nng_dialer_get_int(d, n, v) bind(c, name='nng_dialer_get_int')
            import :: c_char, c_int, nng_dialer
            implicit none
            type(nng_dialer),  intent(in), value :: d
            character(c_char), intent(in)        :: n
            integer(c_int),    intent(out)       :: v
            integer(c_int)                       :: nng_dialer_get_int
        end function nng_dialer_get_int

        ! int nng_dialer_get_ms(nng_dialer d, const char *n, nng_duration *v)
        function nng_dialer_get_ms(d, n, v) bind(c, name='nng_dialer_get_ms')
            import :: c_char, c_int, nng_dialer, nng_duration
            implicit none
            type(nng_dialer),      intent(in), value :: d
            character(c_char),     intent(in)        :: n
            integer(nng_duration), intent(out)       :: v
            integer(c_int)                           :: nng_dialer_get_ms
        end function nng_dialer_get_ms

        ! int nng_dialer_get_size(nng_dialer d, const char *n, size_t *v)
        function nng_dialer_get_size(d, n, v) bind(c, name='nng_dialer_get_size')
            import :: c_char, c_int, c_size_t, nng_dialer
            implicit none
            type(nng_dialer),  intent(in), value :: d
            character(c_char), intent(in)        :: n
            integer(c_size_t), intent(out)       :: v
            integer(c_int)                       :: nng_dialer_get_size
        end function nng_dialer_get_size

        ! int nng_dialer_get_string(nng_dialer d, const char *n, const char **v)
        function nng_dialer_get_string(d, n, v) bind(c, name='nng_dialer_get_string')
            import :: c_char, c_int, c_ptr, nng_dialer
            implicit none
            type(nng_dialer),  intent(in), value :: d
            character(c_char), intent(in)        :: n
            type(c_ptr),       intent(out)       :: v
            integer(c_int)                       :: nng_dialer_get_string
        end function nng_dialer_get_string

        ! int nng_dialer_get_tls(nng_dialer d, nng_tls_config **cfgp)
        function nng_dialer_get_tls(d, cfgp) bind(c, name='nng_dialer_get_tls')
            import :: c_int, c_ptr, nng_dialer
            implicit none
            type(nng_dialer), intent(in), value :: d
            type(c_ptr),      intent(out)       :: cfgp
            integer(c_int)                      :: nng_dialer_get_tls
        end function nng_dialer_get_tls

        ! int nng_dialer_get_uint64(nng_dialer d, const char *, uint64_t *)
        function nng_dialer_get_uint64(d) bind(c, name='nng_dialer_get_uint64')
            import :: c_int, nng_dialer
            implicit none
            type(nng_dialer), intent(in), value :: d
            integer(c_int)                      :: nng_dialer_get_uint64
        end function nng_dialer_get_uint64

        ! int nng_dialer_get_url(nng_dialer d, const nng_url **urlp)
        function nng_dialer_get_url(d, urlp) bind(c, name='nng_dialer_get_url')
            import :: c_int, c_ptr, nng_dialer
            implicit none
            type(nng_dialer), intent(in), value :: d
            type(c_ptr),      intent(out)       :: urlp
            integer(c_int)                      :: nng_dialer_get_url
        end function nng_dialer_get_url

        ! int nng_dialer_id(nng_dialer d)
        function nng_dialer_id(d) bind(c, name='nng_dialer_id')
            import :: c_int, nng_dialer
            implicit none
            type(nng_dialer), intent(in), value :: d
            integer(c_int)                      :: nng_dialer_id
        end function nng_dialer_id

        ! int nng_dialer_set_addr(nng_dialer d, const char *n, const nng_sockaddr *v)
        function nng_dialer_set_addr(d, n, v) bind(c, name='nng_dialer_set_addr')
            import :: c_char, c_int, c_ptr, nng_dialer
            implicit none
            type(nng_dialer),  intent(in), value :: d
            character(c_char), intent(in)        :: n
            type(c_ptr),       intent(in), value :: v
            integer(c_int)                       :: nng_dialer_set_addr
        end function nng_dialer_set_addr

        ! int nng_dialer_set_bool(nng_dialer d, const char *n, bool v)
        function nng_dialer_set_bool(d, n, v) bind(c, name='nng_dialer_set_bool')
            import :: c_bool, c_char, c_int, nng_dialer
            implicit none
            type(nng_dialer),  intent(in), value :: d
            character(c_char), intent(in)        :: n
            logical(c_bool),   intent(in), value :: v
            integer(c_int)                       :: nng_dialer_set_bool
        end function nng_dialer_set_bool

        ! int nng_dialer_set_int(nng_dialer d, const char *n, int v)
        function nng_dialer_set_int(d, n, v) bind(c, name='nng_dialer_set_int')
            import :: c_char, c_int, nng_dialer
            implicit none
            type(nng_dialer),  intent(in), value :: d
            character(c_char), intent(in)        :: n
            integer(c_int),    intent(in), value :: v
            integer(c_int)                       :: nng_dialer_set_int
        end function nng_dialer_set_int

        ! int nng_dialer_set_ms(nng_dialer d, const char *n, nng_duration v)
        function nng_dialer_set_ms(d, n, v) bind(c, name='nng_dialer_set_ms')
            import :: c_char, c_int, nng_dialer, nng_duration
            implicit none
            type(nng_dialer),      intent(in), value :: d
            character(c_char),     intent(in)        :: n
            integer(nng_duration), intent(in), value :: v
            integer(c_int)                           :: nng_dialer_set_ms
        end function nng_dialer_set_ms

        ! int nng_dialer_set_size(nng_dialer d, const char *n, size_t v)
        function nng_dialer_set_size(d, n, v) bind(c, name='nng_dialer_set_size')
            import :: c_char, c_int, c_size_t, nng_dialer
            implicit none
            type(nng_dialer),  intent(in), value :: d
            character(c_char), intent(in)        :: n
            integer(c_size_t), intent(in), value :: v
            integer(c_int)                       :: nng_dialer_set_size
        end function nng_dialer_set_size

        ! int nng_dialer_set_string(nng_dialer d, const char *n, const char *v)
        function nng_dialer_set_string(d, n, v) bind(c, name='nng_dialer_set_string')
            import :: c_char, c_int, nng_dialer
            implicit none
            type(nng_dialer),  intent(in), value :: d
            character(c_char), intent(in)        :: n
            character(c_char), intent(in)        :: v
            integer(c_int)                       :: nng_dialer_set_string
        end function nng_dialer_set_string

        ! int nng_dialer_set_tls(nng_dialer d, nng_tls_config *cfg)
        function nng_dialer_set_tls(d, cfg) bind(c, name='nng_dialer_set_tls')
            import :: c_int, c_ptr, nng_dialer
            implicit none
            type(nng_dialer), intent(in), value :: d
            type(c_ptr),      intent(in), value :: cfg
            integer(c_int)                      :: nng_dialer_set_tls
        end function nng_dialer_set_tls

        ! int nng_dialer_set_uint64(nng_dialer d, const char *n, uint64_t v)
        function nng_dialer_set_uint64(d, n, v) bind(c, name='nng_dialer_set_uint64')
            import :: c_char, c_int, c_uint64_t, nng_dialer
            implicit none
            type(nng_dialer),    intent(in), value :: d
            character(c_char),   intent(in)        :: n
            integer(c_uint64_t), intent(in), value :: v
            integer(c_int)                         :: nng_dialer_set_uint64
        end function nng_dialer_set_uint64

        ! int nng_dialer_start(nng_dialer d, int flags)
        function nng_dialer_start(d, flags) bind(c, name='nng_dialer_start')
            import :: c_int, nng_dialer
            implicit none
            type(nng_dialer), intent(in), value :: d
            integer(c_int),   intent(in), value :: flags
            integer(c_int)                      :: nng_dialer_start
        end function nng_dialer_start

        ! void nng_dialer_start_aio(nng_dialer d, int flags, nng_aio *aio)
        subroutine nng_dialer_start_aio(d, flags, aio) bind(c, name='nng_dialer_start_aio')
            import :: c_int, c_ptr, nng_dialer
            implicit none
            type(nng_dialer), intent(in), value :: d
            integer(c_int),   intent(in), value :: flags
            type(c_ptr),      intent(in), value :: aio
        end subroutine nng_dialer_start_aio

        ! void nng_fini(void)
        subroutine nng_fini() bind(c, name='nng_fini')
        end subroutine nng_fini

        ! void nng_free(void *buf, size_t sz)
        subroutine nng_free_(buf, sz) bind(c, name='nng_free')
            import :: c_ptr, c_size_t
            implicit none
            type(c_ptr),       intent(in), value :: buf
            integer(c_size_t), intent(in), value :: sz
        end subroutine nng_free_

        ! int nng_id_alloc(nng_id_map *map, uint64_t *id, void *v)
        function nng_id_alloc(map, id, v) bind(c, name='nng_id_alloc')
            import :: c_int, c_ptr, c_uint64_t
            implicit none
            type(c_ptr),         intent(in), value :: map
            integer(c_uint64_t), intent(out)       :: id
            type(c_ptr),         intent(in), value :: v
            integer(c_int)                         :: nng_id_alloc
        end function nng_id_alloc

        ! void *nng_id_get(nng_id_map *map, uint64_t id)
        function nng_id_get(map, id) bind(c, name='nng_id_get')
            import :: c_ptr, c_uint64_t
            implicit none
            type(c_ptr),         intent(in), value :: map
            integer(c_uint64_t), intent(in), value :: id
            type(c_ptr)                            :: nng_id_get
        end function nng_id_get

        ! int nng_id_map_alloc(nng_id_map **map, uint64_t lo, uint64_t hi, int flags)
        function nng_id_map_alloc(map, lo, hi, flags) bind(c, name='nng_id_map_alloc')
            import :: c_int, c_ptr, c_uint64_t
            implicit none
            type(c_ptr),         intent(out)       :: map
            integer(c_uint64_t), intent(in), value :: lo
            integer(c_uint64_t), intent(in), value :: hi
            integer(c_int),      intent(in), value :: flags
            integer(c_int)                         :: nng_id_map_alloc
        end function nng_id_map_alloc

        ! void nng_id_map_free(nng_id_map *map)
        subroutine nng_id_map_free_(map) bind(c, name='nng_id_map_free')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: map
        end subroutine nng_id_map_free_

        ! int nng_id_remove(nng_id_map *map, uint64_t id)
        function nng_id_remove(map, id) bind(c, name='nng_id_remove')
            import :: c_int, c_ptr, c_uint64_t
            implicit none
            type(c_ptr),         intent(in), value :: map
            integer(c_uint64_t), intent(in), value :: id
            integer(c_int)                         :: nng_id_remove
        end function nng_id_remove

        ! int nng_id_set(nng_id_map *map, uint64_t id, void *v)
        function nng_id_set(map, id, v) bind(c, name='nng_id_set')
            import :: c_int, c_ptr, c_uint64_t
            implicit none
            type(c_ptr),         intent(in), value :: map
            integer(c_uint64_t), intent(in), value :: id
            type(c_ptr),         intent(in), value :: v
            integer(c_int)                         :: nng_id_set
        end function nng_id_set

        ! bool nng_id_visit(nng_id_map *map, uint64_t *id, void **valp, uint32_t *cursor)
        function nng_id_visit(map, id, valp, cursor) bind(c, name='nng_id_visit')
            import :: c_bool, c_ptr, c_uint32_t, c_uint64_t
            implicit none
            type(c_ptr),         intent(in), value :: map
            integer(c_uint64_t), intent(out)       :: id
            type(c_ptr),         intent(out)       :: valp
            integer(c_uint32_t), intent(out)       :: cursor
            logical(c_bool)                        :: nng_id_visit
        end function nng_id_visit

        ! nng_err nng_init(const nng_init_params *params)
        function nng_init(params) bind(c, name='nng_init')
            import :: nng_err, nng_init_params
            implicit none
            type(nng_init_params), intent(in), optional :: params
            integer(nng_err)                            :: nng_init
        end function nng_init

        ! int nng_listen(nng_socket s, const char *addr, nng_listener *lp, int flags)
        function nng_listen(s, addr, lp, flags) bind(c, name='nng_listen')
            import :: c_char, c_int, nng_listener, nng_socket
            implicit none
            type(nng_socket),   intent(in), value :: s
            character(c_char),  intent(in)        :: addr
            type(nng_listener), intent(out)       :: lp
            integer(c_int),     intent(in), value :: flags
            integer(c_int)                        :: nng_listen
        end function nng_listen

        ! int nng_listen_url(nng_socket s, const nng_url *url, nng_listener *lp, int flags)
        function nng_listen_url(s, url, lp, flags) bind(c, name='nng_listen_url')
            import :: c_int, c_ptr, nng_listener, nng_socket
            implicit none
            type(nng_socket),   intent(in), value :: s
            type(c_ptr),        intent(in), value :: url
            type(nng_listener), intent(out)       :: lp
            integer(c_int),     intent(in), value :: flags
            integer(c_int)                        :: nng_listen_url
        end function nng_listen_url

        ! int nng_listener_close(nng_listener l)
        function nng_listener_close(l) bind(c, name='nng_listener_close')
            import :: c_int, nng_listener
            implicit none
            type(nng_listener), intent(in), value :: l
            integer(c_int)                        :: nng_listener_close
        end function nng_listener_close

        ! int nng_listener_create(nng_listener *lp, nng_socket s, const char *addr)
        function nng_listener_create(lp, s, addr) bind(c, name='nng_listener_create')
            import :: c_char, c_int, nng_listener, nng_socket
            implicit none
            type(nng_listener), intent(out)       :: lp
            type(nng_socket),   intent(in), value :: s
            character(c_char),  intent(in)        :: addr
            integer(c_int)                        :: nng_listener_create
        end function nng_listener_create

        ! int nng_listener_create_url(nng_listener *lp, nng_socket s, const nng_url *url)
        function nng_listener_create_url(lp, s, url) bind(c, name='nng_listener_create_url')
            import :: c_int, c_ptr, nng_listener, nng_socket
            implicit none
            type(nng_listener), intent(out)       :: lp
            type(nng_socket),   intent(in), value :: s
            type(c_ptr),        intent(in), value :: url
            integer(c_int)                        :: nng_listener_create_url
        end function nng_listener_create_url

        ! int nng_listener_get_bool(nng_listener l, const char *n, bool *v)
        function nng_listener_get_bool(l, n, v) bind(c, name='nng_listener_get_bool')
            import :: c_bool, c_char, c_int, nng_listener
            implicit none
            type(nng_listener), intent(in), value :: l
            character(c_char),  intent(in)        :: n
            logical(c_bool),    intent(out)       :: v
            integer(c_int)                        :: nng_listener_get_bool
        end function nng_listener_get_bool

        ! int nng_listener_get_int(nng_listener l, const char *n, int *v)
        function nng_listener_get_int(l, n, v) bind(c, name='nng_listener_get_int')
            import :: c_char, c_int, nng_listener
            implicit none
            type(nng_listener), intent(in), value :: l
            character(c_char),  intent(in)        :: n
            integer(c_int),     intent(out)       :: v
            integer(c_int)                        :: nng_listener_get_int
        end function nng_listener_get_int

        ! int nng_listener_get_ms(nng_listener l, const char *n, nng_duration *v)
        function nng_listener_get_ms(l, n, v) bind(c, name='nng_listener_get_ms')
            import :: c_char, c_int, nng_duration, nng_listener
            implicit none
            type(nng_listener),    intent(in), value :: l
            character(c_char),     intent(in)        :: n
            integer(nng_duration), intent(out)       :: v
            integer(c_int)                           :: nng_listener_get_ms
        end function nng_listener_get_ms

        ! int nng_listener_get_size(nng_listener l, const char *n, size_t *v)
        function nng_listener_get_size(l, n, v) bind(c, name='nng_listener_get_size')
            import :: c_char, c_int, c_size_t, nng_listener
            implicit none
            type(nng_listener), intent(in), value :: l
            character(c_char),  intent(in)        :: n
            integer(c_size_t),  intent(out)       :: v
            integer(c_int)                        :: nng_listener_get_size
        end function nng_listener_get_size

        ! int nng_listener_get_string(nng_listener l, const char *n, const char **v)
        function nng_listener_get_string(l, n, v) bind(c, name='nng_listener_get_string')
            import :: c_char, c_int, c_ptr, nng_listener
            implicit none
            type(nng_listener), intent(in), value :: l
            character(c_char),  intent(in)        :: n
            type(c_ptr),        intent(out)       :: v
            integer(c_int)                        :: nng_listener_get_string
        end function nng_listener_get_string

        ! int nng_listener_get_tls(nng_listener l, nng_tls_config **cfgp)
        function nng_listener_get_tls(l, cfgp) bind(c, name='nng_listener_get_tls')
            import :: c_int, c_ptr, nng_listener
            implicit none
            type(nng_listener), intent(in), value :: l
            type(c_ptr),        intent(out)       :: cfgp
            integer(c_int)                        :: nng_listener_get_tls
        end function nng_listener_get_tls

        ! int nng_listener_get_uint64(nng_listener l, const char *n, uint64_t *v)
        function nng_listener_get_uint64(l, n, v) bind(c, name='nng_listener_get_uint64')
            import :: c_char, c_int, c_uint64_t, nng_listener
            implicit none
            type(nng_listener),  intent(in), value :: l
            character(c_char),   intent(in)        :: n
            integer(c_uint64_t), intent(out)       :: v
            integer(c_int)                         :: nng_listener_get_uint64
        end function nng_listener_get_uint64

        ! int nng_listener_get_url(nng_listener l, const nng_url **urlp)
        function nng_listener_get_url(l, urlp) bind(c, name='nng_listener_get_url')
            import :: c_int, c_ptr, nng_listener
            implicit none
            type(nng_listener), intent(in), value :: l
            type(c_ptr),        intent(out)       :: urlp
            integer(c_int)                        :: nng_listener_get_url
        end function nng_listener_get_url

        ! int nng_listener_id(nng_listener l)
        function nng_listener_id(l) bind(c, name='nng_listener_id')
            import :: c_int, nng_listener
            implicit none
            type(nng_listener), intent(in), value :: l
            integer(c_int)                        :: nng_listener_id
        end function nng_listener_id

        ! int nng_listener_set_bool(nng_listener l, const char *n, bool v)
        function nng_listener_set_bool(l, n, v) bind(c, name='nng_listener_set_bool')
            import :: c_bool, c_char, c_int, nng_listener
            implicit none
            type(nng_listener), intent(in), value :: l
            character(c_char),  intent(in)        :: n
            logical(c_bool),    intent(in), value :: v
            integer(c_int)                        :: nng_listener_set_bool
        end function nng_listener_set_bool

        ! int nng_listener_set_int(nng_listener l, const char *n, int v)
        function nng_listener_set_int(l, n, v) bind(c, name='nng_listener_set_int')
            import :: c_char, c_int, nng_listener
            implicit none
            type(nng_listener), intent(in), value :: l
            character(c_char),  intent(in)        :: n
            integer(c_int),     intent(in), value :: v
            integer(c_int)                        :: nng_listener_set_int
        end function nng_listener_set_int

        ! int nng_listener_set_ms(nng_listener l, const char *n, nng_duration v)
        function nng_listener_set_ms(l, n, v) bind(c, name='nng_listener_set_ms')
            import :: c_char, c_int, nng_duration, nng_listener
            implicit none
            type(nng_listener),    intent(in), value :: l
            character(c_char),     intent(in)        :: n
            integer(nng_duration), intent(in), value :: v
            integer(c_int)                           :: nng_listener_set_ms
        end function nng_listener_set_ms

        ! int nng_listener_set_security_descriptor(nng_listener l, void *cfg)
        function nng_listener_set_security_descriptor(l, cfg) bind(c, name='nng_listener_set_security_descriptor')
            import :: c_int, c_ptr, nng_listener
            implicit none
            type(nng_listener), intent(in), value :: l
            type(c_ptr),        intent(in), value :: cfg
            integer(c_int)                        :: nng_listener_set_security_descriptor
        end function nng_listener_set_security_descriptor

        ! int nng_listener_set_size(nng_listener l, const char *n, size_t v)
        function nng_listener_set_size(l, n, v) bind(c, name='nng_listener_set_size')
            import :: c_char, c_int, c_size_t, nng_listener
            implicit none
            type(nng_listener), intent(in), value :: l
            character(c_char),  intent(in)        :: n
            integer(c_size_t),  intent(in), value :: v
            integer(c_int)                        :: nng_listener_set_size
        end function nng_listener_set_size

        ! int nng_listener_set_string(nng_listener l, const char *n, const char *v)
        function nng_listener_set_string(l, n, v) bind(c, name='nng_listener_set_string')
            import :: c_char, c_int, nng_listener
            implicit none
            type(nng_listener), intent(in), value :: l
            character(c_char),  intent(in)        :: n
            character(c_char),  intent(in)        :: v
            integer(c_int)                        :: nng_listener_set_string
        end function nng_listener_set_string

        ! int nng_listener_set_tls(nng_listener l, nng_tls_config *cfg)
        function nng_listener_set_tls(l, cfg) bind(c, name='nng_listener_set_tls')
            import :: c_int, c_ptr, nng_listener
            implicit none
            type(nng_listener), intent(in), value :: l
            type(c_ptr),        intent(in), value :: cfg
            integer(c_int)                        :: nng_listener_set_tls
        end function nng_listener_set_tls

        ! int nng_listener_set_uint64(nng_listener l, const char *n, uint64_t v)
        function nng_listener_set_uint64(l, n, v) bind(c, name='nng_listener_set_uint64')
            import :: c_char, c_int, c_uint64_t, nng_listener
            implicit none
            type(nng_listener),  intent(in), value :: l
            character(c_char),   intent(in)        :: n
            integer(c_uint64_t), intent(in), value :: v
            integer(c_int)                         :: nng_listener_set_uint64
        end function nng_listener_set_uint64

        ! int nng_listener_start(nng_listener l, int flags)
        function nng_listener_start(l, flags) bind(c, name='nng_listener_start')
            import :: c_int, nng_listener
            implicit none
            type(nng_listener), intent(in), value :: l
            integer(c_int),     intent(in), value :: flags
            integer(c_int)                        :: nng_listener_start
        end function nng_listener_start

        ! void nng_log_auth_(nng_log_level level, const char *msgid, const char *msg)
        subroutine nng_log_auth(level, msgid, msg) bind(c, name='nng_log_auth_')
            import :: c_char, c_int
            implicit none
            integer(c_int),    intent(in), value :: level
            character(c_char), intent(in)        :: msgid
            character(c_char), intent(in)        :: msg
        end subroutine nng_log_auth

        ! void nng_log_debug_(const char *msgid, const char *msg)
        subroutine nng_log_debug(msgid, msg) bind(c, name='nng_log_debug_')
            import :: c_char
            implicit none
            character(c_char), intent(in) :: msgid
            character(c_char), intent(in) :: msg
        end subroutine nng_log_debug

        ! void nng_log_err_(const char *msgid, const char *msg)
        subroutine nng_log_err(msgid, msg) bind(c, name='nng_log_err_')
            import :: c_char
            implicit none
            character(c_char), intent(in) :: msgid
            character(c_char), intent(in) :: msg
        end subroutine nng_log_err

        ! nng_log_level nng_log_get_level(void)
        function nng_log_get_level() bind(c, name='nng_log_get_level')
            import :: c_int
            implicit none
            integer(c_int) :: nng_log_get_level
        end function nng_log_get_level

        ! void nng_log_info_(const char *msgid, const char *msg)
        subroutine nng_log_info(msgid, msg) bind(c, name='nng_log_info_')
            import :: c_char
            implicit none
            character(c_char), intent(in) :: msgid
            character(c_char), intent(in) :: msg
        end subroutine nng_log_info

        ! void nng_log_notice_(const char *msgid, const char *msg)
        subroutine nng_log_notice(msgid, msg) bind(c, name='nng_log_notice_')
            import :: c_char
            implicit none
            character(c_char), intent(in) :: msgid
            character(c_char), intent(in) :: msg
        end subroutine nng_log_notice

        ! void nng_log_set_facility(nng_log_facility facility)
        subroutine nng_log_set_facility(facility) bind(c, name='nng_log_set_facility')
            import :: c_int
            implicit none
            integer(c_int), intent(in), value :: facility
        end subroutine nng_log_set_facility

        ! void nng_log_set_level(nng_log_level level)
        subroutine nng_log_set_level(level) bind(c, name='nng_log_set_level')
            import :: c_int
            implicit none
            integer(c_int), intent(in), value :: level
        end subroutine nng_log_set_level

        ! void nng_log_set_logger(nng_logger logger)
        subroutine nng_log_set_logger(logger) bind(c, name='nng_log_set_logger')
            import :: nng_logger
            implicit none
            procedure(nng_logger) :: logger
        end subroutine nng_log_set_logger

        ! void nng_log_warn_(const char *msgid, const char *msg)
        subroutine nng_log_warn(msgid, msg) bind(c, name='nng_log_warn_')
            import :: c_char
            implicit none
            character(c_char), intent(in) :: msgid
            character(c_char), intent(in) :: msg
        end subroutine nng_log_warn 

        ! int nng_msg_alloc(nng_msg **msgp, size_t sz)
        function nng_msg_alloc(msgp, sz) bind(c, name='nng_msg_alloc')
            import :: c_int, c_ptr, c_size_t
            implicit none
            type(c_ptr),       intent(out)       :: msgp
            integer(c_size_t), intent(in), value :: sz
            integer(c_int)                       :: nng_msg_alloc
        end function nng_msg_alloc

        ! int nng_msg_append(nng_msg *msg, const void *data, size_t sz)
        function nng_msg_append(msg, data, sz) bind(c, name='nng_msg_append')
            import :: c_int, c_ptr, c_size_t
            implicit none
            type(c_ptr),       intent(in), value :: msg
            type(c_ptr),       intent(in), value :: data
            integer(c_size_t), intent(in), value :: sz
            integer(c_int)                       :: nng_msg_append
        end function nng_msg_append

        ! int nng_msg_append_u16(nng_msg *msg, uint16_t v)
        function nng_msg_append_u16(msg, v) bind(c, name='nng_msg_append_u16')
            import :: c_int, c_ptr, c_uint16_t
            implicit none
            type(c_ptr),         intent(in), value :: msg
            integer(c_uint16_t), intent(in), value :: v
            integer(c_int)                         :: nng_msg_append_u16
        end function nng_msg_append_u16

        ! int nng_msg_append_u32(nng_msg *msg, uint32_t v)
        function nng_msg_append_u32(msg, v) bind(c, name='nng_msg_append_u32')
            import :: c_int, c_ptr, c_uint32_t
            implicit none
            type(c_ptr),         intent(in), value :: msg
            integer(c_uint32_t), intent(in), value :: v
            integer(c_int)                         :: nng_msg_append_u32
        end function nng_msg_append_u32

        ! int nng_msg_append_u64(nng_msg *msg, uint64_t v)
        function nng_msg_append_u64(msg, v) bind(c, name='nng_msg_append_u64')
            import :: c_int, c_ptr, c_uint64_t
            implicit none
            type(c_ptr),         intent(in), value :: msg
            integer(c_uint64_t), intent(in), value :: v
            integer(c_int)                         :: nng_msg_append_u64
        end function nng_msg_append_u64

        ! void *nng_msg_body(nng_msg *msg)
        function nng_msg_body(msg) bind(c, name='nng_msg_body')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: msg
            type(c_ptr)                    :: nng_msg_body
        end function nng_msg_body

        ! size_t nng_msg_capacity(nng_msg *msg)
        function nng_msg_capacity(msg) bind(c, name='nng_msg_capacity')
            import :: c_ptr, c_size_t
            implicit none
            type(c_ptr), intent(in), value :: msg
            integer(c_size_t)              :: nng_msg_capacity
        end function nng_msg_capacity

        ! int nng_msg_chop(nng_msg *msg, size_t sz)
        function nng_msg_chop(msg, sz) bind(c, name='nng_msg_chop')
            import :: c_int, c_ptr, c_size_t
            implicit none
            type(c_ptr),       intent(in), value :: msg
            integer(c_size_t), intent(in), value :: sz
            integer(c_int)                       :: nng_msg_chop
        end function nng_msg_chop

        ! int nng_msg_chop_u16(nng_msg *msg, uint16_t *vp)
        function nng_msg_chop_u16(msg, vp) bind(c, name='nng_msg_chop_u16')
            import :: c_int, c_ptr, c_uint16_t
            implicit none
            type(c_ptr),         intent(in), value :: msg
            integer(c_uint16_t), intent(out)       :: vp
            integer(c_int)                         :: nng_msg_chop_u16
        end function nng_msg_chop_u16

        ! int nng_msg_chop_u32(nng_msg *msg, uint32_t *vp)
        function nng_msg_chop_u32(msg, vp) bind(c, name='nng_msg_chop_u32')
            import :: c_int, c_ptr, c_uint32_t
            implicit none
            type(c_ptr),         intent(in), value :: msg
            integer(c_uint32_t), intent(out)       :: vp
            integer(c_int)                         :: nng_msg_chop_u32
        end function nng_msg_chop_u32

        ! int nng_msg_chop_u64(nng_msg *msg, uint64_t *vp)
        function nng_msg_chop_u64(msg, vp) bind(c, name='nng_msg_chop_u64')
            import :: c_int, c_ptr, c_uint64_t
            implicit none
            type(c_ptr),         intent(in), value :: msg
            integer(c_uint64_t), intent(out)       :: vp
            integer(c_int)                         :: nng_msg_chop_u64
        end function nng_msg_chop_u64

        ! void nng_msg_clear(nng_msg *msg)
        subroutine nng_msg_clear(msg) bind(c, name='nng_msg_clear')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: msg
        end subroutine nng_msg_clear

        ! int nng_msg_dup(nng_msg **msgp, const nng_msg *msg)
        function nng_msg_dup(msgp, msg) bind(c, name='nng_msg_dup')
            import :: c_int, c_ptr
            implicit none
            type(c_ptr), intent(out)       :: msgp
            type(c_ptr), intent(in), value :: msg
            integer(c_int)                 :: nng_msg_dup
        end function nng_msg_dup

        ! void nng_msg_free(nng_msg *msg)
        subroutine nng_msg_free_(msg) bind(c, name='nng_msg_free')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: msg
        end subroutine nng_msg_free_

        ! nng_pipe nng_msg_get_pipe(const nng_msg *msg)
        function nng_msg_get_pipe(msg) bind(c, name='nng_msg_get_pipe')
            import :: c_ptr, nng_pipe
            implicit none
            type(c_ptr), intent(in), value :: msg
            type(nng_pipe)                 :: nng_msg_get_pipe
        end function nng_msg_get_pipe

        ! void *nng_msg_header(nng_msg *msg)
        function nng_msg_header(msg) bind(c, name='nng_msg_header')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: msg
            type(c_ptr)                    :: nng_msg_header
        end function nng_msg_header

        ! int nng_msg_header_append(nng_msg *msg, const void *data, size_t sz)
        function nng_msg_header_append(msg, data, sz) bind(c, name='nng_msg_header_append')
            import :: c_int, c_ptr, c_size_t
            implicit none
            type(c_ptr),       intent(in), value :: msg
            type(c_ptr),       intent(in), value :: data
            integer(c_size_t), intent(in), value :: sz
            integer(c_int)                       :: nng_msg_header_append
        end function nng_msg_header_append

        ! int nng_msg_header_append_u16(nng_msg *msg, uint16_t v)
        function nng_msg_header_append_u16(msg, v) bind(c, name='nng_msg_header_append_u16')
            import :: c_int, c_ptr, c_uint16_t
            implicit none
            type(c_ptr),         intent(in), value :: msg
            integer(c_uint16_t), intent(in), value :: v
            integer(c_int)                         :: nng_msg_header_append_u16
        end function nng_msg_header_append_u16

        ! int nng_msg_header_append_u32(nng_msg *msg, uint32_t v)
        function nng_msg_header_append_u32(msg, v) bind(c, name='nng_msg_header_append_u32')
            import :: c_int, c_ptr, c_uint32_t
            implicit none
            type(c_ptr),         intent(in), value :: msg
            integer(c_uint32_t), intent(in), value :: v
            integer(c_int)                         :: nng_msg_header_append_u32
        end function nng_msg_header_append_u32

        ! int nng_msg_header_append_u64(nng_msg *msg, uint64_t v)
        function nng_msg_header_append_u64(msg, v) bind(c, name='nng_msg_header_append_u64')
            import :: c_int, c_ptr, c_uint64_t
            implicit none
            type(c_ptr),         intent(in), value :: msg
            integer(c_uint64_t), intent(in), value :: v
            integer(c_int)                         :: nng_msg_header_append_u64
        end function nng_msg_header_append_u64

        ! int nng_msg_header_chop(nng_msg *msg, size_t sz)
        function nng_msg_header_chop(msg, sz) bind(c, name='nng_msg_header_chop')
            import :: c_int, c_ptr, c_size_t
            implicit none
            type(c_ptr),       intent(in), value :: msg
            integer(c_size_t), intent(in), value :: sz
            integer(c_int)                       :: nng_msg_header_chop
        end function nng_msg_header_chop

        ! int nng_msg_header_chop_u16(nng_msg *msg, uint16_t *vp)
        function nng_msg_header_chop_u16(msg, vp) bind(c, name='nng_msg_header_chop_u16')
            import :: c_int, c_ptr, c_uint16_t
            implicit none
            type(c_ptr),         intent(in), value :: msg
            integer(c_uint16_t), intent(out)       :: vp
            integer(c_int)                         :: nng_msg_header_chop_u16
        end function nng_msg_header_chop_u16

        ! int nng_msg_header_chop_u32(nng_msg *msg, uint32_t *vp)
        function nng_msg_header_chop_u32(msg, vp) bind(c, name='nng_msg_header_chop_u32')
            import :: c_int, c_ptr, c_uint32_t
            implicit none
            type(c_ptr),         intent(in), value :: msg
            integer(c_uint32_t), intent(out)       :: vp
            integer(c_int)                         :: nng_msg_header_chop_u32
        end function nng_msg_header_chop_u32

        ! int nng_msg_header_chop_u64(nng_msg *msg, uint64_t *vp)
        function nng_msg_header_chop_u64(msg, vp) bind(c, name='nng_msg_header_chop_u64')
            import :: c_int, c_ptr, c_uint64_t
            implicit none
            type(c_ptr),         intent(in), value :: msg
            integer(c_uint64_t), intent(out)       :: vp
            integer(c_int)                         :: nng_msg_header_chop_u64
        end function nng_msg_header_chop_u64

        ! void nng_msg_header_clear(nng_msg *msg)
        subroutine nng_msg_header_clear(msg) bind(c, name='nng_msg_header_clear')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: msg
        end subroutine nng_msg_header_clear

        ! int nng_msg_header_insert(nng_msg *msg, const void *data, size_t sz)
        function nng_msg_header_insert(msg, data, sz) bind(c, name='nng_msg_header_insert')
            import :: c_int, c_ptr, c_size_t
            implicit none
            type(c_ptr),       intent(in), value :: msg
            type(c_ptr),       intent(in), value :: data
            integer(c_size_t), intent(in), value :: sz
            integer(c_int)                       :: nng_msg_header_insert
        end function nng_msg_header_insert

        ! int nng_msg_header_insert_u16(nng_msg *msg, uint16_t v)
        function nng_msg_header_insert_u16(msg, v) bind(c, name='nng_msg_header_insert_u16')
            import :: c_int, c_ptr, c_uint16_t
            implicit none
            type(c_ptr),         intent(in), value :: msg
            integer(c_uint16_t), intent(in), value :: v
            integer(c_int)                         :: nng_msg_header_insert_u16
        end function nng_msg_header_insert_u16

        ! int nng_msg_header_insert_u32(nng_msg *msg, uint32_t v)
        function nng_msg_header_insert_u32(msg, v) bind(c, name='nng_msg_header_insert_u32')
            import :: c_int, c_ptr, c_uint32_t
            implicit none
            type(c_ptr),         intent(in), value :: msg
            integer(c_uint32_t), intent(in), value :: v
            integer(c_int)                         :: nng_msg_header_insert_u32
        end function nng_msg_header_insert_u32

        ! int nng_msg_header_insert_u64(nng_msg *msg, uint64_t v)
        function nng_msg_header_insert_u64(msg, v) bind(c, name='nng_msg_header_insert_u64')
            import :: c_int, c_ptr, c_uint64_t
            implicit none
            type(c_ptr),         intent(in), value :: msg
            integer(c_uint64_t), intent(in), value :: v
            integer(c_int)                         :: nng_msg_header_insert_u64
        end function nng_msg_header_insert_u64

        ! size_t nng_msg_header_len(const nng_msg *msg)
        function nng_msg_header_len(msg) bind(c, name='nng_msg_header_len')
            import :: c_ptr, c_size_t
            implicit none
            type(c_ptr), intent(in), value :: msg
            integer(c_size_t)              :: nng_msg_header_len
        end function nng_msg_header_len

        ! int nng_msg_header_trim(nng_msg *msg, size_t sz)
        function nng_msg_header_trim(msg, sz) bind(c, name='nng_msg_header_trim')
            import :: c_int, c_ptr, c_size_t
            implicit none
            type(c_ptr),       intent(in), value :: msg
            integer(c_size_t), intent(in), value :: sz
            integer(c_int)                       :: nng_msg_header_trim
        end function nng_msg_header_trim

        ! int nng_msg_header_trim_u16(nng_msg *msg, uint16_t *vp)
        function nng_msg_header_trim_u16(msg, vp) bind(c, name='nng_msg_header_trim_u16')
            import :: c_int, c_ptr, c_uint16_t
            implicit none
            type(c_ptr),         intent(in), value :: msg
            integer(c_uint16_t), intent(out)       :: vp
            integer(c_int)                         :: nng_msg_header_trim_u16
        end function nng_msg_header_trim_u16

        ! int nng_msg_header_trim_u32(nng_msg *msg, uint32_t *vp)
        function nng_msg_header_trim_u32(msg, vp) bind(c, name='nng_msg_header_trim_u32')
            import :: c_int, c_ptr, c_uint32_t
            implicit none
            type(c_ptr),         intent(in), value :: msg
            integer(c_uint32_t), intent(out)       :: vp
            integer(c_int)                         :: nng_msg_header_trim_u32
        end function nng_msg_header_trim_u32

        ! int nng_msg_header_trim_u64(nng_msg *msg, uint64_t *vp)
        function nng_msg_header_trim_u64(msg, vp) bind(c, name='nng_msg_header_trim_u64')
            import :: c_int, c_ptr, c_uint64_t
            implicit none
            type(c_ptr),         intent(in), value :: msg
            integer(c_uint64_t), intent(out)       :: vp
            integer(c_int)                         :: nng_msg_header_trim_u64
        end function nng_msg_header_trim_u64

        ! int nng_msg_insert(nng_msg *msg, const void *data, size_t sz)
        function nng_msg_insert(msg, data, sz) bind(c, name='nng_msg_insert')
            import :: c_int, c_ptr, c_size_t
            implicit none
            type(c_ptr),       intent(in), value :: msg
            type(c_ptr),       intent(in), value :: data
            integer(c_size_t), intent(in), value :: sz
            integer(c_int)                       :: nng_msg_insert
        end function nng_msg_insert

        ! int nng_msg_insert_u16(nng_msg *msg, uint16_t v)
        function nng_msg_insert_u16(msg, v) bind(c, name='nng_msg_insert_u16')
            import :: c_int, c_ptr, c_uint16_t
            implicit none
            type(c_ptr),         intent(in), value :: msg
            integer(c_uint16_t), intent(in), value :: v
            integer(c_int)                         :: nng_msg_insert_u16
        end function nng_msg_insert_u16

        ! int nng_msg_insert_u32(nng_msg *msg, uint32_t v)
        function nng_msg_insert_u32(msg, v) bind(c, name='nng_msg_insert_u32')
            import :: c_int, c_ptr, c_uint32_t
            implicit none
            type(c_ptr),         intent(in), value :: msg
            integer(c_uint32_t), intent(in), value :: v
            integer(c_int)                         :: nng_msg_insert_u32
        end function nng_msg_insert_u32

        ! int nng_msg_insert_u64(nng_msg *msg, uint64_t v)
        function nng_msg_insert_u64(msg, v) bind(c, name='nng_msg_insert_u64')
            import :: c_int, c_ptr, c_uint64_t
            implicit none
            type(c_ptr),         intent(in), value :: msg
            integer(c_uint64_t), intent(in), value :: v
            integer(c_int)                         :: nng_msg_insert_u64
        end function nng_msg_insert_u64

        ! size_t nng_msg_len(const nng_msg *msg)
        function nng_msg_len(msg) bind(c, name='nng_msg_len')
            import :: c_ptr, c_size_t
            implicit none
            type(c_ptr), intent(in), value :: msg
            integer(c_size_t)              :: nng_msg_len
        end function nng_msg_len

        ! int nng_msg_realloc(nng_msg *msg, size_t sz)
        function nng_msg_realloc(msg, sz) bind(c, name='nng_msg_realloc')
            import :: c_int, c_ptr, c_size_t
            implicit none
            type(c_ptr),       intent(in), value :: msg
            integer(c_size_t), intent(in), value :: sz
            integer(c_int)                       :: nng_msg_realloc
        end function nng_msg_realloc

        ! int nng_msg_reserve(nng_msg *msg, size_t sz)
        function nng_msg_reserve(msg, sz) bind(c, name='nng_msg_reserve')
            import :: c_int, c_ptr, c_size_t
            implicit none
            type(c_ptr),       intent(in), value :: msg
            integer(c_size_t), intent(in), value :: sz
            integer(c_int)                       :: nng_msg_reserve
        end function nng_msg_reserve

        ! void nng_msg_set_pipe(nng_msg *msg, nng_pipe p)
        subroutine nng_msg_set_pipe(msg, p) bind(c, name='nng_msg_set_pipe')
            import :: c_ptr, nng_pipe
            implicit none
            type(c_ptr),    intent(in), value :: msg
            type(nng_pipe), intent(in), value :: p
        end subroutine nng_msg_set_pipe

        ! int nng_msg_trim(nng_msg *msg, size_t sz)
        function nng_msg_trim(msg, sz) bind(c, name='nng_msg_trim')
            import :: c_int, c_ptr, c_size_t
            implicit none
            type(c_ptr),       intent(in), value :: msg
            integer(c_size_t), intent(in), value :: sz
            integer(c_int)                       :: nng_msg_trim
        end function nng_msg_trim

        ! int nng_msg_trim_u16(nng_msg *msg, uint16_t *vp)
        function nng_msg_trim_u16(msg, vp) bind(c, name='nng_msg_trim_u16')
            import :: c_int, c_ptr, c_uint16_t
            implicit none
            type(c_ptr),         intent(in), value :: msg
            integer(c_uint16_t), intent(out)       :: vp
            integer(c_int)                         :: nng_msg_trim_u16
        end function nng_msg_trim_u16

        ! int nng_msg_trim_u32(nng_msg *msg, uint32_t *vp)
        function nng_msg_trim_u32(msg, vp) bind(c, name='nng_msg_trim_u32')
            import :: c_int, c_ptr, c_uint32_t
            implicit none
            type(c_ptr),         intent(in), value :: msg
            integer(c_uint32_t), intent(out)       :: vp
            integer(c_int)                         :: nng_msg_trim_u32
        end function nng_msg_trim_u32

        ! int nng_msg_trim_u64(nng_msg *msg, uint64_t *vp)
        function nng_msg_trim_u64(msg, vp) bind(c, name='nng_msg_trim_u64')
            import :: c_int, c_ptr, c_uint64_t
            implicit none
            type(c_ptr),         intent(in), value :: msg
            integer(c_uint64_t), intent(out)       :: vp
            integer(c_int)                         :: nng_msg_trim_u64
        end function nng_msg_trim_u64

        ! void nng_msleep(nng_duration dur)
        subroutine nng_msleep(dur) bind(c, name='nng_msleep')
            import :: nng_duration
            implicit none
            integer(nng_duration), intent(in), value :: dur
        end subroutine nng_msleep

        ! int nng_mtx_alloc(nng_mtx **mtxp)
        function nng_mtx_alloc(mtxp) bind(c, name='nng_mtx_alloc')
            import :: c_int, c_ptr
            implicit none
            type(c_ptr), intent(out) :: mtxp
            integer(c_int)           :: nng_mtx_alloc
        end function nng_mtx_alloc

        ! void nng_mtx_free(nng_mtx *mtx)
        subroutine nng_mtx_free_(mtx) bind(c, name='nng_mtx_free')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: mtx
        end subroutine nng_mtx_free_

        ! void nng_mtx_lock(nng_mtx *mtx)
        subroutine nng_mtx_lock(mtx) bind(c, name='nng_mtx_lock')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: mtx
        end subroutine nng_mtx_lock

        ! void nng_mtx_unlock(nng_mtx *mtx)
        subroutine nng_mtx_unlock(mtx) bind(c, name='nng_mtx_unlock')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: mtx
        end subroutine nng_mtx_unlock

        ! void nng_null_logger(nng_log_level level, nng_log_facility facility, const char *msgid, const char *msg)
        subroutine nng_null_logger(level, facility, msgid, msg) bind(c, name='nng_null_logger')
            import :: c_char, c_int
            implicit none
            integer(c_int),    intent(in), value :: level
            integer(c_int),    intent(in), value :: facility
            character(c_char), intent(in)        :: msgid
            character(c_char), intent(in)        :: msg
        end subroutine nng_null_logger

        ! int nng_pair0_open(nng_socket *s)
        function nng_pair0_open(s) bind(c, name='nng_pair0_open')
            import :: c_int, nng_socket
            implicit none
            type(nng_socket), intent(out) :: s
            integer(c_int)                :: nng_pair0_open
        end function nng_pair0_open

        ! int nng_pair0_open_raw(nng_socket *s)
        function nng_pair0_open_raw(s) bind(c, name='nng_pair0_open_raw')
            import :: c_int, nng_socket
            implicit none
            type(nng_socket), intent(out) :: s
            integer(c_int)                :: nng_pair0_open_raw
        end function nng_pair0_open_raw

        ! int nng_pair1_open(nng_socket *s)
        function nng_pair1_open(s) bind(c, name='nng_pair1_open')
            import :: c_int, nng_socket
            implicit none
            type(nng_socket), intent(out) :: s
            integer(c_int)                :: nng_pair1_open
        end function nng_pair1_open

        ! int nng_pair1_open_poly(nng_socket *s)
        function nng_pair1_open_poly(s) bind(c, name='nng_pair1_open_poly')
            import :: c_int, nng_socket
            implicit none
            type(nng_socket), intent(out) :: s
            integer(c_int)                :: nng_pair1_open_poly
        end function nng_pair1_open_poly

        ! int nng_pair1_open_raw(nng_socket *s)
        function nng_pair1_open_raw(s) bind(c, name='nng_pair1_open_raw')
            import :: c_int, nng_socket
            implicit none
            type(nng_socket), intent(out) :: s
            integer(c_int)                :: nng_pair1_open_raw
        end function nng_pair1_open_raw

        ! nng_err nng_pipe_close(nng_pipe p)
        function nng_pipe_close(p) bind(c, name='nng_pipe_close')
            import :: nng_err, nng_pipe
            implicit none
            type(nng_pipe), intent(in), value :: p
            integer(nng_err)                  :: nng_pipe_close
        end function nng_pipe_close

        ! nng_dialer nng_pipe_dialer(nng_pipe p)
        function nng_pipe_dialer(p) bind(c, name='nng_pipe_dialer')
            import :: nng_dialer, nng_pipe
            implicit none
            type(nng_pipe), intent(in), value :: p
            type(nng_dialer)                  :: nng_pipe_dialer
        end function nng_pipe_dialer

        ! nng_err nng_pipe_get_bool(nng_pipe p, const char *n, bool *v)
        function nng_pipe_get_bool(p, n, v) bind(c, name='nng_pipe_get_bool')
            import :: c_bool, c_char, nng_err, nng_pipe
            implicit none
            type(nng_pipe),    intent(in), value :: p
            character(c_char), intent(in)        :: n
            logical(c_bool),   intent(out)       :: v
            integer(nng_err)                     :: nng_pipe_get_bool
        end function nng_pipe_get_bool

        ! nng_err nng_pipe_get_int(nng_pipe p, const char *n, int *v)
        function nng_pipe_get_int(p, n, v) bind(c, name='nng_pipe_get_int')
            import :: c_char, c_int, nng_err, nng_pipe
            implicit none
            type(nng_pipe),    intent(in), value :: p
            character(c_char), intent(in)        :: n
            integer(c_int),    intent(out)       :: v
            integer(nng_err)                     :: nng_pipe_get_int
        end function nng_pipe_get_int

        ! nng_err nng_pipe_get_ms(nng_pipe p, const char *n, nng_duration *v)
        function nng_pipe_get_ms(p, n, v) bind(c, name='nng_pipe_get_ms')
            import :: c_char, nng_duration, nng_err, nng_pipe
            implicit none
            type(nng_pipe),        intent(in), value :: p
            character(c_char),     intent(in)        :: n
            integer(nng_duration), intent(out)       :: v
            integer(nng_err)                         :: nng_pipe_get_ms
        end function nng_pipe_get_ms

        ! nng_err nng_pipe_get_size(nng_pipe p, const char *n, size_t *v)
        function nng_pipe_get_size(p, n, v) bind(c, name='nng_pipe_get_size')
            import :: c_char, c_size_t, nng_err, nng_pipe
            implicit none
            type(nng_pipe),    intent(in), value :: p
            character(c_char), intent(in)        :: n
            integer(c_size_t), intent(out)       :: v
            integer(nng_err)                     :: nng_pipe_get_size
        end function nng_pipe_get_size

        ! nng_err nng_pipe_get_strcpy(nng_pipe p, const char *n, char *buf, size_t len)
        function nng_pipe_get_strcpy(p, n, buf, len) bind(c, name='nng_pipe_get_strcpy')
            import :: c_char, c_size_t, nng_err, nng_pipe
            implicit none
            type(nng_pipe),    intent(in), value :: p
            character(c_char), intent(in)        :: n
            character(c_char), intent(in)        :: buf
            integer(c_size_t), intent(in), value :: len
            integer(nng_err)                     :: nng_pipe_get_strcpy
        end function nng_pipe_get_strcpy

        ! nng_err nng_pipe_get_strdup(nng_pipe p, const char *n, char **v)
        function nng_pipe_get_strdup(p, n, v) bind(c, name='nng_pipe_get_strdup')
            import :: c_char, c_ptr, nng_err, nng_pipe
            implicit none
            type(nng_pipe),    intent(in), value :: p
            character(c_char), intent(in)        :: n
            type(c_ptr),       intent(out)       :: v
            integer(nng_err)                     :: nng_pipe_get_strdup
        end function nng_pipe_get_strdup

        ! nng_err nng_pipe_get_string(nng_pipe p, const char *n, const char **v)
        function nng_pipe_get_string(p, n, v) bind(c, name='nng_pipe_get_string')
            import :: c_char, c_ptr, nng_err, nng_pipe
            implicit none
            type(nng_pipe),    intent(in), value :: p
            character(c_char), intent(in)        :: n
            type(c_ptr),       intent(out)       :: v
            integer(nng_err)                     :: nng_pipe_get_string
        end function nng_pipe_get_string

        ! nng_err nng_pipe_get_strlen(nng_pipe p, const char *n, size_t *v)
        function nng_pipe_get_strlen(p, n, v) bind(c, name='nng_pipe_get_strlen')
            import :: c_char, c_size_t, nng_err, nng_pipe
            implicit none
            type(nng_pipe),    intent(in), value :: p
            character(c_char), intent(in)        :: n
            integer(c_size_t), intent(out)       :: v
            integer(nng_err)                     :: nng_pipe_get_strlen
        end function nng_pipe_get_strlen

        ! int nng_pipe_id(nng_pipe p)
        function nng_pipe_id(p) bind(c, name='nng_pipe_id')
            import :: c_int, nng_pipe
            implicit none
            type(nng_pipe), intent(in), value :: p
            integer(c_int)                    :: nng_pipe_id
        end function nng_pipe_id

        ! nng_listener nng_pipe_listener(nng_pipe p)
        function nng_pipe_listener(p) bind(c, name='nng_pipe_listener')
            import :: nng_listener, nng_pipe
            implicit none
            type(nng_pipe), intent(in), value :: p
            type(nng_listener)                :: nng_pipe_listener
        end function nng_pipe_listener

        ! nng_err nng_pipe_notify(nng_socket s, nng_pipe_ev ev, nng_pipe_cb cb, void *arg)
        function nng_pipe_notify(s, ev, cb, arg) bind(c, name='nng_pipe_notify')
            import :: c_funptr, c_int, c_ptr, nng_err, nng_socket
            implicit none
            type(nng_socket), intent(in), value :: s
            integer(c_int),   intent(in), value :: ev
            type(c_funptr),   intent(in), value :: cb
            type(c_ptr),      intent(in), value :: arg
            integer(nng_err)                    :: nng_pipe_notify
        end function nng_pipe_notify

        ! nng_err nng_pipe_peer_addr(nng_pipe p, nng_sockaddr *sap)
        function nng_pipe_peer_addr(p, sap) bind(c, name='nng_pipe_peer_addr')
            import :: c_ptr, nng_err, nng_pipe
            implicit none
            type(nng_pipe), intent(in), value :: p
            type(c_ptr),    intent(in), value :: sap
            integer(nng_err)                  :: nng_pipe_peer_addr
        end function nng_pipe_peer_addr

        ! nng_err nng_pipe_peer_cert(nng_pipe p, nng_tls_cert **certp)
        function nng_pipe_peer_cert(p, certp) bind(c, name='nng_pipe_peer_cert')
            import :: c_ptr, nng_err, nng_pipe
            implicit none
            type(nng_pipe), intent(in), value :: p
            type(c_ptr),    intent(out)       :: certp
            integer(nng_err)                  :: nng_pipe_peer_cert
        end function nng_pipe_peer_cert

        ! nng_err nng_pipe_self_addr(nng_pipe p, nng_sockaddr *sap)
        function nng_pipe_self_addr(p, sap) bind(c, name='nng_pipe_self_addr')
            import :: c_ptr, nng_err, nng_pipe
            implicit none
            type(nng_pipe), intent(in), value :: p
            type(c_ptr),    intent(in), value :: sap
            integer(nng_err)                  :: nng_pipe_self_addr
        end function nng_pipe_self_addr

        ! nng_socket nng_pipe_socket(nng_pipe p)
        function nng_pipe_socket(p) bind(c, name='nng_pipe_socket')
            import :: nng_pipe, nng_socket
            implicit none
            type(nng_pipe), intent(in), value :: p
            type(nng_socket)                  :: nng_pipe_socket
        end function nng_pipe_socket

        ! int nng_pub0_open(nng_socket *s)
        function nng_pub0_open(s) bind(c, name='nng_pub0_open')
            import :: c_int, nng_socket
            implicit none
            type(nng_socket), intent(out) :: s
            integer(c_int)                :: nng_pub0_open
        end function nng_pub0_open

        ! int nng_pub0_open_raw(nng_socket *s)
        function nng_pub0_open_raw(s) bind(c, name='nng_pub0_open_raw')
            import :: c_int, nng_socket
            implicit none
            type(nng_socket), intent(out) :: s
            integer(c_int)                :: nng_pub0_open_raw
        end function nng_pub0_open_raw

        ! int nng_pull0_open(nng_socket *s)
        function nng_pull0_open(s) bind(c, name='nng_pull0_open')
            import :: c_int, nng_socket
            implicit none
            type(nng_socket), intent(out) :: s
            integer(c_int)                :: nng_pull0_open
        end function nng_pull0_open

        ! int nng_pull0_open_raw(nng_socket *s)
        function nng_pull0_open_raw(s) bind(c, name='nng_pull0_open_raw')
            import :: c_int, nng_socket
            implicit none
            type(nng_socket), intent(out) :: s
            integer(c_int)                :: nng_pull0_open_raw
        end function nng_pull0_open_raw

        ! int nng_push0_open(nng_socket *s)
        function nng_push0_open(s) bind(c, name='nng_push0_open')
            import :: c_int, nng_socket
            implicit none
            type(nng_socket), intent(out) :: s
            integer(c_int)                :: nng_push0_open
        end function nng_push0_open

        ! int nng_push0_open_raw(nng_socket *s)
        function nng_push0_open_raw(s) bind(c, name='nng_push0_open_raw')
            import :: c_int, nng_socket
            implicit none
            type(nng_socket), intent(out) :: s
            integer(c_int)                :: nng_push0_open_raw
        end function nng_push0_open_raw

        ! uint32_t nng_random(void)
        function nng_random() bind(c, name='nng_random')
            import :: c_uint32_t
            implicit none
            integer(c_uint32_t) :: nng_random
        end function nng_random

        ! int nng_recv(nng_socket s, void *buf, size_t *szp, int flags)
        function nng_recv(s, buf, szp, flags) bind(c, name='nng_recv')
            import :: c_int, c_ptr, c_size_t, nng_socket
            implicit none
            type(nng_socket),  intent(in), value :: s
            type(c_ptr),       intent(in), value :: buf
            integer(c_size_t), intent(out)       :: szp
            integer(c_int),    intent(in), value :: flags
            integer(c_int)                       :: nng_recv
        end function nng_recv

        ! int nng_recvmsg(nng_socket s, nng_msg **msgp, int flags)
        function nng_recvmsg(s, msgp, flags) bind(c, name='nng_recvmsg')
            import :: c_int, c_ptr, nng_socket
            implicit none
            type(nng_socket), intent(in), value :: s
            type(c_ptr),      intent(out)       :: msgp
            integer(c_int),   intent(in), value :: flags
            integer(c_int)                      :: nng_recvmsg
        end function nng_recvmsg

        ! int nng_rep0_open(nng_socket *s)
        function nng_rep0_open(s) bind(c, name='nng_rep0_open')
            import :: c_int, nng_socket
            implicit none
            type(nng_socket), intent(out) :: s
            integer(c_int)                :: nng_rep0_open
        end function nng_rep0_open

        ! int nng_rep0_open_raw(nng_socket *s)
        function nng_rep0_open_raw(s) bind(c, name='nng_rep0_open_raw')
            import :: c_int, nng_socket
            implicit none
            type(nng_socket), intent(out) :: s
            integer(c_int)                :: nng_rep0_open_raw
        end function nng_rep0_open_raw

        ! int nng_req0_open(nng_socket *s)
        function nng_req0_open(s) bind(c, name='nng_req0_open')
            import :: c_int, nng_socket
            implicit none
            type(nng_socket), intent(out) :: s
            integer(c_int)                :: nng_req0_open
        end function nng_req0_open

        ! int nng_req0_open_raw(nng_socket *s)
        function nng_req0_open_raw(s) bind(c, name='nng_req0_open_raw')
            import :: c_int, nng_socket
            implicit none
            type(nng_socket), intent(out) :: s
            integer(c_int)                :: nng_req0_open_raw
        end function nng_req0_open_raw

        ! int nng_respondent0_open(nng_socket *s)
        function nng_respondent0_open(s) bind(c, name='nng_respondent0_open')
            import :: c_int, nng_socket
            implicit none
            type(nng_socket), intent(out) :: s
            integer(c_int)                :: nng_respondent0_open
        end function nng_respondent0_open

        ! int nng_respondent0_open_raw(nng_socket *s)
        function nng_respondent0_open_raw(s) bind(c, name='nng_respondent0_open_raw')
            import :: c_int, nng_socket
            implicit none
            type(nng_socket), intent(out) :: s
            integer(c_int)                :: nng_respondent0_open_raw
        end function nng_respondent0_open_raw

        ! int nng_send(nng_socket s, const void *buf, size_t sz, int flags)
        function nng_send(s, buf, sz, flags) bind(c, name='nng_send')
            import :: c_int, c_ptr, c_size_t, nng_socket
            implicit none
            type(nng_socket),  intent(in), value :: s
            type(c_ptr),       intent(in), value :: buf
            integer(c_size_t), intent(in), value :: sz
            integer(c_int),    intent(in), value :: flags
            integer(c_int)                       :: nng_send
        end function nng_send

        ! int nng_sendmsg(nng_socket s, nng_msg *msg, int flags)
        function nng_sendmsg(s, msg, flags) bind(c, name='nng_sendmsg')
            import :: c_int, c_ptr, nng_socket
            implicit none
            type(nng_socket), intent(in), value :: s
            type(c_ptr),      intent(in), value :: msg
            integer(c_int),   intent(in), value :: flags
            integer(c_int)                      :: nng_sendmsg
        end function nng_sendmsg

        ! void nng_sleep_aio(nng_duration dur, nng_aio *aio)
        subroutine nng_sleep_aio(dur, aio) bind(c, name='nng_sleep_aio')
            import :: c_ptr, nng_duration
            implicit none
            integer(nng_duration), intent(in), value :: dur
            type(c_ptr),           intent(in), value :: aio
        end subroutine nng_sleep_aio

        ! bool nng_sockaddr_equal(const nng_sockaddr *sa1, const nng_sockaddr *sa2)
        function nng_sockaddr_equal(sa1, sa2) bind(c, name='nng_sockaddr_equal')
            import :: c_bool, c_ptr
            implicit none
            type(c_ptr), intent(in), value :: sa1
            type(c_ptr), intent(in), value :: sa2
            logical(c_bool)                :: nng_sockaddr_equal
        end function nng_sockaddr_equal

        ! uint64_t nng_sockaddr_hash(const nng_sockaddr *sa)
        function nng_sockaddr_hash(sa) bind(c, name='nng_sockaddr_hash')
            import :: c_ptr, c_uint64_t
            implicit none
            type(c_ptr), intent(in), value :: sa
            integer(c_uint64_t)            :: nng_sockaddr_hash
        end function nng_sockaddr_hash

        ! uint32_t nng_sockaddr_port(const nng_sockaddr *sa)
        function nng_sockaddr_port(sa) bind(c, name='nng_sockaddr_port')
            import :: c_ptr, c_uint32_t
            implicit none
            type(c_ptr), intent(in), value :: sa
            integer(c_uint32_t)            :: nng_sockaddr_port
        end function nng_sockaddr_port

        ! int nng_socket_close(nng_socket s)
        function nng_socket_close(s) bind(c, name='nng_socket_close')
            import :: c_int, nng_socket
            implicit none
            type(nng_socket), intent(in), value :: s
            integer(c_int)                      :: nng_socket_close
        end function nng_socket_close

        ! int nng_socket_get_bool(nng_socket s, const char *n, bool *v)
        function nng_socket_get_bool(s, n, v) bind(c, name='nng_socket_get_bool')
            import :: c_bool, c_char, c_int, nng_socket
            implicit none
            type(nng_socket),  intent(in), value :: s
            character(c_char), intent(in)        :: n
            logical(c_bool),   intent(out)       :: v
            integer(c_int)                       :: nng_socket_get_bool
        end function nng_socket_get_bool

        ! int nng_socket_get_int(nng_socket s, const char *n, int *v)
        function nng_socket_get_int(s, n, v) bind(c, name='nng_socket_get_int')
            import :: c_char, c_int, nng_socket
            implicit none
            type(nng_socket),  intent(in), value :: s
            character(c_char), intent(in)        :: n
            integer(c_int),    intent(out)       :: v
            integer(c_int)                       :: nng_socket_get_int
        end function nng_socket_get_int

        ! int nng_socket_get_ms(nng_socket s, const char *n, nng_duration *v)
        function nng_socket_get_ms(s, n, v) bind(c, name='nng_socket_get_ms')
            import :: c_char, c_int, nng_duration, nng_socket
            implicit none
            type(nng_socket),      intent(in), value :: s
            character(c_char),     intent(in)        :: n
            integer(nng_duration), intent(out)       :: v
            integer(c_int)                           :: nng_socket_get_ms
        end function nng_socket_get_ms

        ! int nng_socket_get_recv_poll_fd(nng_socket s, int *fdp)
        function nng_socket_get_recv_poll_fd(s, fdp) bind(c, name='nng_socket_get_recv_poll_fd')
            import :: c_int, nng_socket
            implicit none
            type(nng_socket), intent(in), value :: s
            integer(c_int),   intent(out)       :: fdp
            integer(c_int)                      :: nng_socket_get_recv_poll_fd
        end function nng_socket_get_recv_poll_fd

        ! int nng_socket_get_send_poll_fd(nng_socket s, int *fdp)
        function nng_socket_get_send_poll_fd(s, fdp) bind(c, name='nng_socket_get_send_poll_fd')
            import :: c_int, nng_socket
            implicit none
            type(nng_socket), intent(in), value :: s
            integer(c_int),   intent(out)       :: fdp
            integer(c_int)                      :: nng_socket_get_send_poll_fd
        end function nng_socket_get_send_poll_fd

        ! int nng_socket_get_size(nng_socket s, const char *n, size_t *v)
        function nng_socket_get_size(s, n, v) bind(c, name='nng_socket_get_size')
            import :: c_char, c_int, c_size_t, nng_socket
            implicit none
            type(nng_socket),  intent(in), value :: s
            character(c_char), intent(in)        :: n
            integer(c_size_t), intent(out)       :: v
            integer(c_int)                       :: nng_socket_get_size
        end function nng_socket_get_size

        ! int nng_socket_id(nng_socket s)
        function nng_socket_id(s) bind(c, name='nng_socket_id')
            import :: c_int, nng_socket
            implicit none
            type(nng_socket), intent(in), value :: s
            integer(c_int)                      :: nng_socket_id
        end function nng_socket_id

        ! nng_err nng_socket_pair(int fds[2])
        function nng_socket_pair(fds) bind(c, name='nng_socket_pair')
            import :: c_int, nng_err
            implicit none
            integer(c_int), intent(in), value :: fds
            integer(nng_err)                  :: nng_socket_pair
        end function nng_socket_pair

        ! int nng_socket_peer_id(nng_socket s, uint16_t *idp)
        function nng_socket_peer_id(s, idp) bind(c, name='nng_socket_peer_id')
            import :: c_int, c_uint16_t, nng_socket
            implicit none
            type(nng_socket),    intent(in), value :: s
            integer(c_uint16_t), intent(out)       :: idp
            integer(c_int)                         :: nng_socket_peer_id
        end function nng_socket_peer_id

        ! int nng_socket_peer_name(nng_socket s, const char **namep)
        function nng_socket_peer_name(s, namep) bind(c, name='nng_socket_peer_name')
            import :: c_int, c_ptr, nng_socket
            implicit none
            type(nng_socket), intent(in), value :: s
            type(c_ptr),      intent(out)       :: namep
            integer(c_int)                      :: nng_socket_peer_name
        end function nng_socket_peer_name

        ! int nng_socket_proto_id(nng_socket s, uint16_t *idp)
        function nng_socket_proto_id(s, idp) bind(c, name='nng_socket_proto_id')
            import :: c_int, c_uint16_t, nng_socket
            implicit none
            type(nng_socket),    intent(in), value :: s
            integer(c_uint16_t), intent(out)       :: idp
            integer(c_int)                         :: nng_socket_proto_id
        end function nng_socket_proto_id

        ! int nng_socket_proto_name(nng_socket s, const char **namep)
        function nng_socket_proto_name(s, namep) bind(c, name='nng_socket_proto_name')
            import :: c_int, c_ptr, nng_socket
            implicit none
            type(nng_socket), intent(in), value :: s
            type(c_ptr),      intent(out)       :: namep
            integer(c_int)                      :: nng_socket_proto_name
        end function nng_socket_proto_name

        ! int nng_socket_raw(nng_socket s, bool *rawp)
        function nng_socket_raw(s, rawp) bind(c, name='nng_socket_raw')
            import :: c_bool, c_int, nng_socket
            implicit none
            type(nng_socket), intent(in), value :: s
            logical(c_bool),  intent(out)       :: rawp
            integer(c_int)                      :: nng_socket_raw
        end function nng_socket_raw

        ! void nng_socket_recv(nng_socket s, nng_aio *aio)
        subroutine nng_socket_recv(s, aio) bind(c, name='nng_socket_recv')
            import :: c_ptr, nng_socket
            implicit none
            type(nng_socket), intent(in), value :: s
            type(c_ptr),      intent(in), value :: aio
        end subroutine nng_socket_recv

        ! void nng_socket_send(nng_socket s, nng_aio *aio)
        subroutine nng_socket_send(s, aio) bind(c, name='nng_socket_send')
            import :: c_ptr, nng_socket
            implicit none
            type(nng_socket), intent(in), value :: s
            type(c_ptr),      intent(in), value :: aio
        end subroutine nng_socket_send

        ! int nng_socket_set_bool(nng_socket s, const char *n, bool v)
        function nng_socket_set_bool(s, n, v) bind(c, name='nng_socket_set_bool')
            import :: c_bool, c_char, c_int, nng_socket
            implicit none
            type(nng_socket),  intent(in), value :: s
            character(c_char), intent(in)        :: n
            logical(c_bool),   intent(in), value :: v
            integer(c_int)                       :: nng_socket_set_bool
        end function nng_socket_set_bool

        ! int nng_socket_set_int(nng_socket s, const char *n, int v)
        function nng_socket_set_int(s, n, v) bind(c, name='nng_socket_set_int')
            import :: c_char, c_int, nng_socket
            implicit none
            type(nng_socket),  intent(in), value :: s
            character(c_char), intent(in)        :: n
            integer(c_int),    intent(in), value :: v
            integer(c_int)                       :: nng_socket_set_int
        end function nng_socket_set_int

        ! int nng_socket_set_ms(nng_socket s, const char *n, nng_duration v)
        function nng_socket_set_ms(s, n, v) bind(c, name='nng_socket_set_ms')
            import :: c_char, c_int, nng_duration, nng_socket
            implicit none
            type(nng_socket),      intent(in), value :: s
            character(c_char),     intent(in)        :: n
            integer(nng_duration), intent(in), value :: v
            integer(c_int)                           :: nng_socket_set_ms
        end function nng_socket_set_ms

        ! int nng_socket_set_size(nng_socket s, const char *n, size_t v)
        function nng_socket_set_size(s, n, v) bind(c, name='nng_socket_set_size')
            import :: c_char, c_int, c_size_t, nng_socket
            implicit none
            type(nng_socket),  intent(in), value :: s
            character(c_char), intent(in)        :: n
            integer(c_size_t), intent(in), value :: v
            integer(c_int)                       :: nng_socket_set_size
        end function nng_socket_set_size

        ! bool nng_stat_bool(const nng_stat *stat)
        function nng_stat_bool(stat) bind(c, name='nng_stat_bool')
            import :: c_bool, c_ptr
            implicit none
            type(c_ptr), intent(in), value :: stat
            logical(c_bool)                :: nng_stat_bool
        end function nng_stat_bool

        ! const nng_stat *nng_stat_child(const nng_stat *stat)
        function nng_stat_child(stat) bind(c, name='nng_stat_child')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: stat
            type(c_ptr)                    :: nng_stat_child
        end function nng_stat_child

        ! const char *nng_stat_desc(const nng_stat *stat)
        function nng_stat_desc_(stat) bind(c, name='nng_stat_desc')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: stat
            type(c_ptr)                    :: nng_stat_desc_
        end function nng_stat_desc_

        ! const nng_stat *nng_stat_find(const nng_stat *stat, const char *name)
        function nng_stat_find(stat, name) bind(c, name='nng_stat_find')
            import :: c_char, c_ptr
            implicit none
            type(c_ptr),       intent(in), value :: stat
            character(c_char), intent(in)        :: name
            type(c_ptr)                          :: nng_stat_find
        end function nng_stat_find

        ! const nng_stat *nng_stat_find_dialer(const nng_stat *stat, nng_dialer d)
        function nng_stat_find_dialer(stat, d) bind(c, name='nng_stat_find_dialer')
            import :: c_ptr, nng_dialer
            implicit none
            type(c_ptr),      intent(in), value :: stat
            type(nng_dialer), intent(in), value :: d
            type(c_ptr)                         :: nng_stat_find_dialer
        end function nng_stat_find_dialer

        ! const nng_stat *nng_stat_find_listener(const nng_stat *stat, nng_listener l)
        function nng_stat_find_listener(stat, l) bind(c, name='nng_stat_find_listener')
            import :: c_ptr, nng_listener
            implicit none
            type(c_ptr),        intent(in), value :: stat
            type(nng_listener), intent(in), value :: l
            type(c_ptr)                           :: nng_stat_find_listener
        end function nng_stat_find_listener

        ! const nng_stat *nng_stat_find_socket(const nng_stat *stat, nng_socket s)
        function nng_stat_find_socket(stat, s) bind(c, name='nng_stat_find_socket')
            import :: c_ptr, nng_socket
            implicit none
            type(c_ptr),      intent(in), value :: stat
            type(nng_socket), intent(in), value :: s
            type(c_ptr)                         :: nng_stat_find_socket
        end function nng_stat_find_socket

        ! const char *nng_stat_name(const nng_stat *stat)
        function nng_stat_name_(stat) bind(c, name='nng_stat_name')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: stat
            type(c_ptr)                    :: nng_stat_name_
        end function nng_stat_name_

        ! const nng_stat *nng_stat_next(const nng_stat *stat)
        function nng_stat_next(stat) bind(c, name='nng_stat_next')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: stat
            type(c_ptr)                    :: nng_stat_next
        end function nng_stat_next

        ! const char *nng_stat_string(const nng_stat *stat)
        function nng_stat_string_(stat) bind(c, name='nng_stat_string')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: stat
            type(c_ptr)                    :: nng_stat_string_
        end function nng_stat_string_

        ! uint64_t nng_stat_timestamp(const nng_stat *stat)
        function nng_stat_timestamp(stat) bind(c, name='nng_stat_timestamp')
            import :: c_ptr, c_uint64_t
            implicit none
            type(c_ptr), intent(in), value :: stat
            integer(c_uint64_t)            :: nng_stat_timestamp
        end function nng_stat_timestamp

        ! int nng_stat_type(const nng_stat *stat)
        function nng_stat_type(stat) bind(c, name='nng_stat_type')
            import :: c_int, c_ptr
            implicit none
            type(c_ptr), intent(in), value :: stat
            integer(c_int)                 :: nng_stat_type
        end function nng_stat_type

        ! int nng_stat_unit(const nng_stat *stat)
        function nng_stat_unit(stat) bind(c, name='nng_stat_unit')
            import :: c_int, c_ptr
            implicit none
            type(c_ptr), intent(in), value :: stat
            integer(c_int)                 :: nng_stat_unit
        end function nng_stat_unit

        ! uint64_t nng_stat_value(const nng_stat *stat)
        function nng_stat_value(stat) bind(c, name='nng_stat_value')
            import :: c_ptr, c_uint64_t
            implicit none
            type(c_ptr), intent(in), value :: stat
            integer(c_uint64_t)            :: nng_stat_value
        end function nng_stat_value

        ! void nng_stats_dump(const nng_stat *stat)
        subroutine nng_stats_dump(stat) bind(c, name='nng_stats_dump')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: stat
        end subroutine nng_stats_dump

        ! void nng_stats_free(nng_stat *stat)
        subroutine nng_stats_free_(stat) bind(c, name='nng_stats_free')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: stat
        end subroutine nng_stats_free_

        ! int nng_stats_get(nng_stat **statp)
        function nng_stats_get(statp) bind(c, name='nng_stats_get')
            import :: c_int, c_ptr
            implicit none
            type(c_ptr), intent(out) :: statp
            integer(c_int)           :: nng_stats_get
        end function nng_stats_get

        ! void nng_stderr_logger(nng_log_level level, nng_log_facility facility, const char *msgid, const char *msg)
        subroutine nng_stderr_logger(level, facility, msgid, msg) bind(c, name='nng_stderr_logger')
            import :: c_char, c_int
            implicit none
            integer(c_int),    intent(in), value :: level
            integer(c_int),    intent(in), value :: facility
            character(c_char), intent(in)        :: msgid
            character(c_char), intent(in)        :: msg
        end subroutine nng_stderr_logger

        ! const char *nng_str_sockaddr(const nng_sockaddr *sa, char *buf, size_t bufsz)
        function nng_str_sockaddr_(sa, buf, bufsz) bind(c, name='nng_str_sockaddr')
            import :: c_char, c_ptr, c_size_t
            implicit none
            type(c_ptr),       intent(in), value :: sa
            character(c_char), intent(in)        :: buf
            integer(c_size_t), intent(in), value :: bufsz
            type(c_ptr)                          :: nng_str_sockaddr_
        end function nng_str_sockaddr_

        ! char *nng_strdup(const char *src)
        function nng_strdup(src) bind(c, name='nng_strdup')
            import :: c_char, c_ptr
            implicit none
            character(c_char), intent(in) :: src
            type(c_ptr)                   :: nng_strdup
        end function nng_strdup

        ! void nng_stream_close(nng_stream *s)
        subroutine nng_stream_close(s) bind(c, name='nng_stream_close')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: s
        end subroutine nng_stream_close

        ! nng_err nng_stream_dialer_alloc(nng_stream_dialer **dp, const char *v)
        function nng_stream_dialer_alloc(dp, v) bind(c, name='nng_stream_dialer_alloc')
            import :: c_char, c_ptr, nng_err
            implicit none
            type(c_ptr),       intent(out) :: dp
            character(c_char), intent(in)  :: v
            integer(nng_err)               :: nng_stream_dialer_alloc
        end function nng_stream_dialer_alloc

        ! nng_err nng_stream_dialer_alloc_url(nng_stream_dialer **dp, const nng_url *url)
        function nng_stream_dialer_alloc_url(dp, url) bind(c, name='nng_stream_dialer_alloc_url')
            import :: c_ptr, nng_err
            implicit none
            type(c_ptr), intent(out)       :: dp
            type(c_ptr), intent(in), value :: url
            integer(nng_err)               :: nng_stream_dialer_alloc_url
        end function nng_stream_dialer_alloc_url

        ! void nng_stream_dialer_close(nng_stream_dialer *d)
        subroutine nng_stream_dialer_close(d) bind(c, name='nng_stream_dialer_close')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: d
        end subroutine nng_stream_dialer_close

        ! void nng_stream_dialer_dial(nng_stream_dialer *d, nng_aio *aio)
        subroutine nng_stream_dialer_dial(d, aio) bind(c, name='nng_stream_dialer_dial')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: d
            type(c_ptr), intent(in), value :: aio
        end subroutine nng_stream_dialer_dial

        ! void nng_stream_dialer_free(nng_stream_dialer *d)
        subroutine nng_stream_dialer_free_(d) bind(c, name='nng_stream_dialer_free')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: d
        end subroutine nng_stream_dialer_free_

        ! nng_err nng_stream_dialer_get_bool(nng_stream_dialer *d, const char *n, bool *v)
        function nng_stream_dialer_get_bool(d, n, v) bind(c, name='nng_stream_dialer_get_bool')
            import :: c_bool, c_char, c_ptr, nng_err
            implicit none
            type(c_ptr),       intent(in), value :: d
            character(c_char), intent(in)        :: n
            logical(c_bool),   intent(out)       :: v
            integer(nng_err)                     :: nng_stream_dialer_get_bool
        end function nng_stream_dialer_get_bool

        ! nng_err nng_stream_dialer_get_int(nng_stream_dialer *d, const char *n, int *v)
        function nng_stream_dialer_get_int(d, n, v) bind(c, name='nng_stream_dialer_get_int')
            import :: c_char, c_int, c_ptr, nng_err
            implicit none
            type(c_ptr),       intent(in), value :: d
            character(c_char), intent(in)        :: n
            integer(c_int),    intent(out)       :: v
            integer(nng_err)                     :: nng_stream_dialer_get_int
        end function nng_stream_dialer_get_int

        ! nng_err nng_stream_dialer_get_ms(nng_stream_dialer *d, const char *n, nng_duration *v)
        function nng_stream_dialer_get_ms(d, n, v) bind(c, name='nng_stream_dialer_get_ms')
            import :: c_char, c_ptr, nng_duration, nng_err
            implicit none
            type(c_ptr),           intent(in), value :: d
            character(c_char),     intent(in)        :: n
            integer(nng_duration), intent(out)       :: v
            integer(nng_err)                         :: nng_stream_dialer_get_ms
        end function nng_stream_dialer_get_ms

        ! nng_err nng_stream_dialer_get_size(nng_stream_dialer *d, const char *n, size_t *v)
        function nng_stream_dialer_get_size(d, n, v) bind(c, name='nng_stream_dialer_get_size')
            import :: c_char, c_ptr, c_size_t, nng_err
            implicit none
            type(c_ptr),       intent(in), value :: d
            character(c_char), intent(in)        :: n
            integer(c_size_t), intent(out)       :: v
            integer(nng_err)                     :: nng_stream_dialer_get_size
        end function nng_stream_dialer_get_size

        ! nng_err nng_stream_dialer_get_string(nng_stream_dialer *d, const char *n, const char **v)
        function nng_stream_dialer_get_string(d, n, v) bind(c, name='nng_stream_dialer_get_string')
            import :: c_char, c_ptr, nng_err
            implicit none
            type(c_ptr),       intent(in), value :: d
            character(c_char), intent(in)        :: n
            type(c_ptr),       intent(out)       :: v
            integer(nng_err)                     :: nng_stream_dialer_get_string
        end function nng_stream_dialer_get_string

        ! nng_err nng_stream_dialer_get_tls(nng_stream_dialer *d, nng_tls_config **cfgp)
        function nng_stream_dialer_get_tls(d, cfgp) bind(c, name='nng_stream_dialer_get_tls')
            import :: c_ptr, nng_err
            implicit none
            type(c_ptr), intent(in), value :: d
            type(c_ptr), intent(out)       :: cfgp
            integer(nng_err)               :: nng_stream_dialer_get_tls
        end function nng_stream_dialer_get_tls

        ! nng_err nng_stream_dialer_set_addr(nng_stream_dialer *d, const char *n, const nng_sockaddr *v)
        function nng_stream_dialer_set_addr(d, n, v) bind(c, name='nng_stream_dialer_set_addr')
            import :: c_char, c_ptr, nng_err
            implicit none
            type(c_ptr),       intent(in), value :: d
            character(c_char), intent(in)        :: n
            type(c_ptr),       intent(in), value :: v
            integer(nng_err)                     :: nng_stream_dialer_set_addr
        end function nng_stream_dialer_set_addr

        ! nng_err nng_stream_dialer_set_bool(nng_stream_dialer *d, const char *n, bool v)
        function nng_stream_dialer_set_bool(d, n, v) bind(c, name='nng_stream_dialer_set_bool')
            import :: c_bool, c_char, c_ptr, nng_err
            implicit none
            type(c_ptr),       intent(in), value :: d
            character(c_char), intent(in)        :: n
            logical(c_bool),   intent(in), value :: v
            integer(nng_err)                     :: nng_stream_dialer_set_bool
        end function nng_stream_dialer_set_bool

        ! nng_err nng_stream_dialer_set_int(nng_stream_dialer *d, const char *n, int v)
        function nng_stream_dialer_set_int(d, n, v) bind(c, name='nng_stream_dialer_set_int')
            import :: c_char, c_int, c_ptr, nng_err
            implicit none
            type(c_ptr),       intent(in), value :: d
            character(c_char), intent(in)        :: n
            integer(c_int),    intent(in), value :: v
            integer(nng_err)                     :: nng_stream_dialer_set_int
        end function nng_stream_dialer_set_int

        ! nng_err nng_stream_dialer_set_ms(nng_stream_dialer *d, const char *n, nng_duration v)
        function nng_stream_dialer_set_ms(d, n, v) bind(c, name='nng_stream_dialer_set_ms')
            import :: c_char, c_ptr, nng_duration, nng_err
            implicit none
            type(c_ptr),           intent(in), value :: d
            character(c_char),     intent(in)        :: n
            integer(nng_duration), intent(in), value :: v
            integer(nng_err)                         :: nng_stream_dialer_set_ms
        end function nng_stream_dialer_set_ms

        ! nng_err nng_stream_dialer_set_size(nng_stream_dialer *d, const char *n, size_t v)
        function nng_stream_dialer_set_size(d, n, v) bind(c, name='nng_stream_dialer_set_size')
            import :: c_char, c_ptr, c_size_t, nng_err
            implicit none
            type(c_ptr),       intent(in), value :: d
            character(c_char), intent(in)        :: n
            integer(c_size_t), intent(in), value :: v
            integer(nng_err)                     :: nng_stream_dialer_set_size
        end function nng_stream_dialer_set_size

        ! nng_err nng_stream_dialer_set_string(nng_stream_dialer *d, const char *n, const char *v)
        function nng_stream_dialer_set_string(d, n, v) bind(c, name='nng_stream_dialer_set_string')
            import :: c_char, c_ptr, nng_err
            implicit none
            type(c_ptr),       intent(in), value :: d
            character(c_char), intent(in)        :: n
            character(c_char), intent(in)        :: v
            integer(nng_err)                     :: nng_stream_dialer_set_string
        end function nng_stream_dialer_set_string

        ! nng_err nng_stream_dialer_set_tls(nng_stream_dialer *d, nng_tls_config *cfg)
        function nng_stream_dialer_set_tls(d, cfg) bind(c, name='nng_stream_dialer_set_tls')
            import :: c_ptr, nng_err
            implicit none
            type(c_ptr), intent(in), value :: d
            type(c_ptr), intent(in), value :: cfg
            integer(nng_err)               :: nng_stream_dialer_set_tls
        end function nng_stream_dialer_set_tls

        ! void nng_stream_dialer_stop(nng_stream_dialer *d)
        subroutine nng_stream_dialer_stop(d) bind(c, name='nng_stream_dialer_stop')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: d
        end subroutine nng_stream_dialer_stop

        ! void nng_stream_free(nng_stream *s)
        subroutine nng_stream_free_(s) bind(c, name='nng_stream_free')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: s
        end subroutine nng_stream_free_

        ! nng_err nng_stream_get_bool(nng_stream *s, const char *n, bool *v)
        function nng_stream_get_bool(s, n, v) bind(c, name='nng_stream_get_bool')
            import :: c_bool, c_char, c_ptr, nng_err
            implicit none
            type(c_ptr),       intent(in), value :: s
            character(c_char), intent(in)        :: n
            logical(c_bool),   intent(out)       :: v
            integer(nng_err)                     :: nng_stream_get_bool
        end function nng_stream_get_bool

        ! nng_err nng_stream_get_int(nng_stream *s, const char *n, int *v)
        function nng_stream_get_int(s, n, v) bind(c, name='nng_stream_get_int')
            import :: c_char, c_int, c_ptr, nng_err
            implicit none
            type(c_ptr),       intent(in), value :: s
            character(c_char), intent(in)        :: n
            integer(c_int),    intent(out)       :: v
            integer(nng_err)                     :: nng_stream_get_int
        end function nng_stream_get_int

        ! nng_err nng_stream_get_ms(nng_stream *s, const char *n, nng_duration *v)
        function nng_stream_get_ms(s, n, v) bind(c, name='nng_stream_get_ms')
            import :: c_char, c_ptr, nng_duration, nng_err
            implicit none
            type(c_ptr),           intent(in), value :: s
            character(c_char),     intent(in)        :: n
            integer(nng_duration), intent(out)       :: v
            integer(nng_err)                         :: nng_stream_get_ms
        end function nng_stream_get_ms

        ! nng_err nng_stream_get_size(nng_stream *s, const char *n, size_t *v)
        function nng_stream_get_size(s, n, v) bind(c, name='nng_stream_get_size')
            import :: c_char, c_ptr, c_size_t, nng_err
            implicit none
            type(c_ptr),       intent(in), value :: s
            character(c_char), intent(in)        :: n
            integer(c_size_t), intent(out)       :: v
            integer(nng_err)                     :: nng_stream_get_size
        end function nng_stream_get_size

        ! nng_err nng_stream_get_string(nng_stream *s, const char *n, const char **v)
        function nng_stream_get_string(s, n, v) bind(c, name='nng_stream_get_string')
            import :: c_char, c_ptr, nng_err
            implicit none
            type(c_ptr),       intent(in), value :: s
            character(c_char), intent(in)        :: n
            type(c_ptr),       intent(out)       :: v
            integer(nng_err)                     :: nng_stream_get_string
        end function nng_stream_get_string

        ! void nng_stream_listener_accept(nng_stream_listener *l, nng_aio *aio)
        subroutine nng_stream_listener_accept(l, aio) bind(c, name='nng_stream_listener_accept')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: l
            type(c_ptr), intent(in), value :: aio
        end subroutine nng_stream_listener_accept

        ! nng_err nng_stream_listener_alloc(nng_stream_listener **lp, const char *)
        function nng_stream_listener_alloc(lp) bind(c, name='nng_stream_listener_alloc')
            import :: c_ptr, nng_err
            implicit none
            type(c_ptr), intent(out) :: lp
            integer(nng_err)         :: nng_stream_listener_alloc
        end function nng_stream_listener_alloc

        ! nng_err nng_stream_listener_alloc_url(nng_stream_listener **lp, const nng_url *url)
        function nng_stream_listener_alloc_url(lp, url) bind(c, name='nng_stream_listener_alloc_url')
            import :: c_ptr, nng_err
            implicit none
            type(c_ptr), intent(out)       :: lp
            type(c_ptr), intent(in), value :: url
            integer(nng_err)               :: nng_stream_listener_alloc_url
        end function nng_stream_listener_alloc_url

        ! void nng_stream_listener_close(nng_stream_listener *l)
        subroutine nng_stream_listener_close(l) bind(c, name='nng_stream_listener_close')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: l
        end subroutine nng_stream_listener_close

        ! void nng_stream_listener_free(nng_stream_listener *l)
        subroutine nng_stream_listener_free_(l) bind(c, name='nng_stream_listener_free')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: l
        end subroutine nng_stream_listener_free_

        ! nng_err nng_stream_listener_get_bool(nng_stream_listener *l, const char *, bool *)
        function nng_stream_listener_get_bool(l) bind(c, name='nng_stream_listener_get_bool')
            import :: c_ptr, nng_err
            implicit none
            type(c_ptr), intent(in), value :: l
            integer(nng_err)               :: nng_stream_listener_get_bool
        end function nng_stream_listener_get_bool

        ! nng_err nng_stream_listener_get_int(nng_stream_listener *l, const char *, int *)
        function nng_stream_listener_get_int(l) bind(c, name='nng_stream_listener_get_int')
            import :: c_ptr, nng_err
            implicit none
            type(c_ptr), intent(in), value :: l
            integer(nng_err)               :: nng_stream_listener_get_int
        end function nng_stream_listener_get_int

        ! nng_err nng_stream_listener_get_ms(nng_stream_listener *l, const char *, nng_duration *)
        function nng_stream_listener_get_ms(l) bind(c, name='nng_stream_listener_get_ms')
            import :: c_ptr, nng_err
            implicit none
            type(c_ptr), intent(in), value :: l
            integer(nng_err)               :: nng_stream_listener_get_ms
        end function nng_stream_listener_get_ms

        ! nng_err nng_stream_listener_get_size(nng_stream_listener *l, const char *, size_t *)
        function nng_stream_listener_get_size(l) bind(c, name='nng_stream_listener_get_size')
            import :: c_ptr, nng_err
            implicit none
            type(c_ptr), intent(in), value :: l
            integer(nng_err)               :: nng_stream_listener_get_size
        end function nng_stream_listener_get_size

        ! nng_err nng_stream_listener_get_string(nng_stream_listener *l, const char *, const char **)
        function nng_stream_listener_get_string(l) bind(c, name='nng_stream_listener_get_string')
            import :: c_ptr, nng_err
            implicit none
            type(c_ptr), intent(in), value :: l
            integer(nng_err)               :: nng_stream_listener_get_string
        end function nng_stream_listener_get_string

        ! nng_err nng_stream_listener_get_tls(nng_stream_listener *l, nng_tls_config **cfgp)
        function nng_stream_listener_get_tls(l, cfgp) bind(c, name='nng_stream_listener_get_tls')
            import :: c_ptr, nng_err
            implicit none
            type(c_ptr), intent(in), value :: l
            type(c_ptr), intent(out)       :: cfgp
            integer(nng_err              ) :: nng_stream_listener_get_tls
        end function nng_stream_listener_get_tls

        ! nng_err nng_stream_listener_listen(nng_stream_listener *l)
        function nng_stream_listener_listen(l) bind(c, name='nng_stream_listener_listen')
            import :: c_ptr, nng_err
            implicit none
            type(c_ptr), intent(in), value :: l
            integer(nng_err)               :: nng_stream_listener_listen
        end function nng_stream_listener_listen

        ! nng_err nng_stream_listener_set_addr(nng_stream_listener *l, const char *n, const nng_sockaddr *v)
        function nng_stream_listener_set_addr(l, n, v) bind(c, name='nng_stream_listener_set_addr')
            import :: c_char, c_ptr, nng_err
            implicit none
            type(c_ptr),       intent(in), value :: l
            character(c_char), intent(in)        :: n
            type(c_ptr),       intent(in), value :: v
            integer(nng_err)                     :: nng_stream_listener_set_addr
        end function nng_stream_listener_set_addr

        ! nng_err nng_stream_listener_set_bool(nng_stream_listener *l, const char *n, bool v)
        function nng_stream_listener_set_bool(l, n, v) bind(c, name='nng_stream_listener_set_bool')
            import :: c_bool, c_char, c_ptr, nng_err
            implicit none
            type(c_ptr),       intent(in), value :: l
            character(c_char), intent(in)        :: n
            logical(c_bool),   intent(in), value :: v
            integer(nng_err)                     :: nng_stream_listener_set_bool
        end function nng_stream_listener_set_bool

        ! nng_err nng_stream_listener_set_int(nng_stream_listener *l, const char *n, int v)
        function nng_stream_listener_set_int(l, n, v) bind(c, name='nng_stream_listener_set_int')
            import :: c_char, c_int, c_ptr, nng_err
            implicit none
            type(c_ptr),       intent(in), value :: l
            character(c_char), intent(in)        :: n
            integer(c_int),    intent(in), value :: v
            integer(nng_err)                     :: nng_stream_listener_set_int
        end function nng_stream_listener_set_int

        ! nng_err nng_stream_listener_set_ms(nng_stream_listener *l, const char *n, nng_duration v)
        function nng_stream_listener_set_ms(l, n, v) bind(c, name='nng_stream_listener_set_ms')
            import :: c_char, c_ptr, nng_duration, nng_err
            implicit none
            type(c_ptr),           intent(in), value :: l
            character(c_char),     intent(in)        :: n
            integer(nng_duration), intent(in), value :: v
            integer(nng_err)                         :: nng_stream_listener_set_ms
        end function nng_stream_listener_set_ms

        ! nng_err nng_stream_listener_set_security_descriptor(nng_stream_listener *l, void *pdesc)
        function nng_stream_listener_set_security_descriptor(l, pdesc) bind(c, name='nng_stream_listener_set_security_descriptor')
            import :: c_ptr, nng_err
            implicit none
            type(c_ptr), intent(in), value :: l
            type(c_ptr), intent(in), value :: pdesc
            integer(nng_err)               :: nng_stream_listener_set_security_descriptor
        end function nng_stream_listener_set_security_descriptor

        ! nng_err nng_stream_listener_set_size(nng_stream_listener *l, const char *n, size_t v)
        function nng_stream_listener_set_size(l, n, v) bind(c, name='nng_stream_listener_set_size')
            import :: c_char, c_ptr, c_size_t, nng_err
            implicit none
            type(c_ptr),       intent(in), value :: l
            character(c_char), intent(in)        :: n
            integer(c_size_t), intent(in), value :: v
            integer(nng_err)                     :: nng_stream_listener_set_size
        end function nng_stream_listener_set_size

        ! nng_err nng_stream_listener_set_string(nng_stream_listener *l, const char *n, const char *v)
        function nng_stream_listener_set_string(l, n, v) bind(c, name='nng_stream_listener_set_string')
            import :: c_char, c_ptr, nng_err
            implicit none
            type(c_ptr),       intent(in), value :: l
            character(c_char), intent(in)        :: n
            character(c_char), intent(in)        :: v
            integer(nng_err)                     :: nng_stream_listener_set_string
        end function nng_stream_listener_set_string

        ! nng_err nng_stream_listener_set_tls(nng_stream_listener *l, nng_tls_config *cfg)
        function nng_stream_listener_set_tls(l, cfg) bind(c, name='nng_stream_listener_set_tls')
            import :: c_ptr, nng_err
            implicit none
            type(c_ptr), intent(in), value :: l
            type(c_ptr), intent(in), value :: cfg
            integer(nng_err)               :: nng_stream_listener_set_tls
        end function nng_stream_listener_set_tls

        ! void nng_stream_listener_stop(nng_stream_listener *l)
        subroutine nng_stream_listener_stop(l) bind(c, name='nng_stream_listener_stop')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: l
        end subroutine nng_stream_listener_stop

        ! const nng_sockaddr *nng_stream_peer_addr(nng_stream *s)
        function nng_stream_peer_addr(s) bind(c, name='nng_stream_peer_addr')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: s
            type(c_ptr)                    :: nng_stream_peer_addr
        end function nng_stream_peer_addr

        ! nng_err nng_stream_peer_cert(nng_stream *s, nng_tls_cert **certp)
        function nng_stream_peer_cert(s, certp) bind(c, name='nng_stream_peer_cert')
            import :: c_ptr, nng_err
            implicit none
            type(c_ptr), intent(in), value :: s
            type(c_ptr), intent(out)       :: certp
            integer(nng_err)               :: nng_stream_peer_cert
        end function nng_stream_peer_cert

        ! void nng_stream_recv(nng_stream *s, nng_aio *aio)
        subroutine nng_stream_recv(s, aio) bind(c, name='nng_stream_recv')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: s
            type(c_ptr), intent(in), value :: aio
        end subroutine nng_stream_recv

        ! const nng_sockaddr *nng_stream_self_addr(nng_stream *s)
        function nng_stream_self_addr(s) bind(c, name='nng_stream_self_addr')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: s
            type(c_ptr)                    :: nng_stream_self_addr
        end function nng_stream_self_addr

        ! void nng_stream_send(nng_stream *s, nng_aio *aio)
        subroutine nng_stream_send(s, aio) bind(c, name='nng_stream_send')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: s
            type(c_ptr), intent(in), value :: aio
        end subroutine nng_stream_send

        ! void nng_stream_stop(nng_stream *s)
        subroutine nng_stream_stop(s) bind(c, name='nng_stream_stop')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: s
        end subroutine nng_stream_stop

        ! const char *nng_strerror(nng_err num)
        function nng_strerror_(num) bind(c, name='nng_strerror')
            import :: c_ptr, nng_err
            implicit none
            integer(nng_err), intent(in), value :: num
            type(c_ptr)                         :: nng_strerror_
        end function nng_strerror_

        ! void nng_strfree(char *str)
        subroutine nng_strfree_(str) bind(c, name='nng_strfree')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: str
        end subroutine nng_strfree_

        ! int nng_sub0_ctx_subscribe(nng_ctx ctx, const void *buf, size_t sz)
        function nng_sub0_ctx_subscribe(ctx, buf, sz) bind(c, name='nng_sub0_ctx_subscribe')
            import :: c_int, c_ptr, c_size_t, nng_ctx
            implicit none
            type(nng_ctx),     intent(in), value :: ctx
            type(c_ptr),       intent(in), value :: buf
            integer(c_size_t), intent(in), value :: sz
            integer(c_int)                       :: nng_sub0_ctx_subscribe
        end function nng_sub0_ctx_subscribe

        ! int nng_sub0_ctx_unsubscribe(nng_ctx ctx, const void *buf, size_t sz)
        function nng_sub0_ctx_unsubscribe(ctx, buf, sz) bind(c, name='nng_sub0_ctx_unsubscribe')
            import :: c_int, c_ptr, c_size_t, nng_ctx
            implicit none
            type(nng_ctx),     intent(in), value :: ctx
            type(c_ptr),       intent(in), value :: buf
            integer(c_size_t), intent(in), value :: sz
            integer(c_int)                       :: nng_sub0_ctx_unsubscribe
        end function nng_sub0_ctx_unsubscribe

        ! int nng_sub0_open(nng_socket *s)
        function nng_sub0_open(s) bind(c, name='nng_sub0_open')
            import :: c_int, nng_socket
            implicit none
            type(nng_socket), intent(out) :: s
            integer(c_int)                :: nng_sub0_open
        end function nng_sub0_open

        ! int nng_sub0_open_raw(nng_socket *s)
        function nng_sub0_open_raw(s) bind(c, name='nng_sub0_open_raw')
            import :: c_int, nng_socket
            implicit none
            type(nng_socket), intent(out) :: s
            integer(c_int)                :: nng_sub0_open_raw
        end function nng_sub0_open_raw

        ! int nng_sub0_socket_subscribe(nng_socket s, const void *buf, size_t sz)
        function nng_sub0_socket_subscribe(s, buf, sz) bind(c, name='nng_sub0_socket_subscribe')
            import :: c_int, c_ptr, c_size_t, nng_socket
            implicit none
            type(nng_socket),  intent(in), value :: s
            type(c_ptr),       intent(in), value :: buf
            integer(c_size_t), intent(in), value :: sz
            integer(c_int)                       :: nng_sub0_socket_subscribe
        end function nng_sub0_socket_subscribe

        ! int nng_sub0_socket_unsubscribe(nng_socket s, const void *buf, size_t sz)
        function nng_sub0_socket_unsubscribe(s, buf, sz) bind(c, name='nng_sub0_socket_unsubscribe')
            import :: c_int, c_ptr, c_size_t, nng_socket
            implicit none
            type(nng_socket),  intent(in), value :: s
            type(c_ptr),       intent(in), value :: buf
            integer(c_size_t), intent(in), value :: sz
            integer(c_int)                       :: nng_sub0_socket_unsubscribe
        end function nng_sub0_socket_unsubscribe

        ! int nng_surveyor0_open(nng_socket *s)
        function nng_surveyor0_open(s) bind(c, name='nng_surveyor0_open')
            import :: c_int, nng_socket
            implicit none
            type(nng_socket), intent(out) :: s
            integer(c_int)                :: nng_surveyor0_open
        end function nng_surveyor0_open

        ! int nng_surveyor0_open_raw(nng_socket *s)
        function nng_surveyor0_open_raw(s) bind(c, name='nng_surveyor0_open_raw')
            import :: c_int, nng_socket
            implicit none
            type(nng_socket), intent(out) :: s
            integer(c_int)                :: nng_surveyor0_open_raw
        end function nng_surveyor0_open_raw

        ! void nng_system_logger(nng_log_level level, nng_log_facility facility, const char *msgid, const char *msg)
        subroutine nng_system_logger(level, facility, msgid, msg) bind(c, name='nng_system_logger')
            import :: c_char, c_int
            implicit none
            integer(c_int),    intent(in), value :: level
            integer(c_int),    intent(in), value :: facility
            character(c_char), intent(in)        :: msgid
            character(c_char), intent(in)        :: msg
        end subroutine nng_system_logger

        ! int nng_thread_create(nng_thread **threadp, void (*fn)(void *), void *arg)
        function nng_thread_create(threadp, fn, arg) bind(c, name='nng_thread_create')
            import :: c_funptr, c_int, c_ptr
            implicit none
            type(c_ptr),    intent(out)       :: threadp
            type(c_funptr), intent(in), value :: fn
            type(c_ptr),    intent(in), value :: arg
            integer(c_int)                    :: nng_thread_create
        end function nng_thread_create

        ! void nng_thread_destroy(nng_thread *thread)
        subroutine nng_thread_destroy(thread) bind(c, name='nng_thread_destroy')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: thread
        end subroutine nng_thread_destroy

        ! void nng_thread_set_name(nng_thread *thread, const char *name)
        subroutine nng_thread_set_name(thread, name) bind(c, name='nng_thread_set_name')
            import :: c_char, c_ptr
            implicit none
            type(c_ptr),       intent(in), value :: thread
            character(c_char), intent(in)        :: name
        end subroutine nng_thread_set_name

        ! void nng_tls_cert_der(nng_tls_cert *cert, uint8_t *buf, size_t *sz)
        subroutine nng_tls_cert_der(cert, buf, sz) bind(c, name='nng_tls_cert_der')
            import :: c_ptr, c_size_t, c_uint8_t
            implicit none
            type(c_ptr),        intent(in), value :: cert
            integer(c_uint8_t), intent(out)       :: buf
            integer(c_size_t),  intent(out)       :: sz
        end subroutine nng_tls_cert_der

        ! nng_err nng_tls_cert_issuer(nng_tls_cert *cert, char **namep)
        function nng_tls_cert_issuer(cert, namep) bind(c, name='nng_tls_cert_issuer')
            import :: c_ptr, nng_err
            implicit none
            type(c_ptr), intent(in), value :: cert
            type(c_ptr), intent(out)       :: namep
            integer(nng_err)               :: nng_tls_cert_issuer
        end function nng_tls_cert_issuer

        ! nng_err nng_tls_cert_next_alt(nng_tls_cert *cert, char **alt)
        function nng_tls_cert_next_alt(cert, alt) bind(c, name='nng_tls_cert_next_alt')
            import :: c_ptr, nng_err
            implicit none
            type(c_ptr), intent(in), value :: cert
            type(c_ptr), intent(out)       :: alt
            integer(nng_err)               :: nng_tls_cert_next_alt
        end function nng_tls_cert_next_alt

        ! nng_err nng_tls_cert_not_after(nng_tls_cert *cert, tm *tmp)
        function nng_tls_cert_not_after(cert, tmp) bind(c, name='nng_tls_cert_not_after')
            import :: c_ptr, nng_err
            implicit none
            type(c_ptr), intent(in), value :: cert
            type(c_ptr), intent(in), value :: tmp
            integer(nng_err)               :: nng_tls_cert_not_after
        end function nng_tls_cert_not_after

        ! nng_err nng_tls_cert_not_before(nng_tls_cert *cert, tm *tmp)
        function nng_tls_cert_not_before(cert, tmp) bind(c, name='nng_tls_cert_not_before')
            import :: c_ptr, nng_err
            implicit none
            type(c_ptr), intent(in), value :: cert
            type(c_ptr), intent(in), value :: tmp
            integer(nng_err)               :: nng_tls_cert_not_before
        end function nng_tls_cert_not_before

        ! nng_err nng_tls_cert_parse_der(nng_tls_cert **certp, const uint8_t *der, size_t sz)
        function nng_tls_cert_parse_der(certp, der, sz) bind(c, name='nng_tls_cert_parse_der')
            import :: c_ptr, c_size_t, c_uint8_t, nng_err
            implicit none
            type(c_ptr),        intent(out)       :: certp
            integer(c_uint8_t), intent(in)        :: der(*)
            integer(c_size_t),  intent(in), value :: sz
            integer(nng_err)                      :: nng_tls_cert_parse_der
        end function nng_tls_cert_parse_der

        ! nng_err nng_tls_cert_parse_pem(nng_tls_cert **certp, const char *pem, size_t sz)
        function nng_tls_cert_parse_pem(certp, pem, sz) bind(c, name='nng_tls_cert_parse_pem')
            import :: c_char, c_ptr, c_size_t, nng_err
            implicit none
            type(c_ptr),       intent(out)       :: certp
            character(c_char), intent(in)        :: pem
            integer(c_size_t), intent(in), value :: sz
            integer(nng_err)                     :: nng_tls_cert_parse_pem
        end function nng_tls_cert_parse_pem

        ! nng_err nng_tls_cert_serial_number(nng_tls_cert *cert, char **serialp)
        function nng_tls_cert_serial_number(cert, serialp) bind(c, name='nng_tls_cert_serial_number')
            import :: c_ptr, nng_err
            implicit none
            type(c_ptr), intent(in), value :: cert
            type(c_ptr), intent(out)       :: serialp
            integer(nng_err)               :: nng_tls_cert_serial_number
        end function nng_tls_cert_serial_number

        ! nng_err nng_tls_cert_subject(nng_tls_cert *cert, char **namep)
        function nng_tls_cert_subject(cert, namep) bind(c, name='nng_tls_cert_subject')
            import :: c_ptr, nng_err
            implicit none
            type(c_ptr), intent(in), value :: cert
            type(c_ptr), intent(out)       :: namep
            integer(nng_err)               :: nng_tls_cert_subject
        end function nng_tls_cert_subject

        ! nng_err nng_tls_cert_subject_cn(nng_tls_cert *cert, char **cnp)
        function nng_tls_cert_subject_cn(cert, cnp) bind(c, name='nng_tls_cert_subject_cn')
            import :: c_ptr, nng_err
            implicit none
            type(c_ptr), intent(in), value :: cert
            type(c_ptr), intent(out)       :: cnp
            integer(nng_err)               :: nng_tls_cert_subject_cn
        end function nng_tls_cert_subject_cn

        ! int nng_tls_config_alloc(nng_tls_config **cfgp, nng_tls_mode mode)
        function nng_tls_config_alloc(cfgp, mode) bind(c, name='nng_tls_config_alloc')
            import :: c_int, c_ptr
            implicit none
            type(c_ptr),    intent(out)       :: cfgp
            integer(c_int), intent(in), value :: mode
            integer(c_int)                    :: nng_tls_config_alloc
        end function nng_tls_config_alloc

        ! int nng_tls_config_auth_mode(nng_tls_config *cfg, nng_tls_auth_mode mode)
        function nng_tls_config_auth_mode(cfg, mode) bind(c, name='nng_tls_config_auth_mode')
            import :: c_int, c_ptr
            implicit none
            type(c_ptr),    intent(in), value :: cfg
            integer(c_int), intent(in), value :: mode
            integer(c_int)                    :: nng_tls_config_auth_mode
        end function nng_tls_config_auth_mode

        ! int nng_tls_config_ca_chain(nng_tls_config *cfg, const char *certs, const char *crl)
        function nng_tls_config_ca_chain(cfg, certs, crl) bind(c, name='nng_tls_config_ca_chain')
            import :: c_char, c_int, c_ptr
            implicit none
            type(c_ptr),       intent(in), value :: cfg
            character(c_char), intent(in)        :: certs
            character(c_char), intent(in)        :: crl
            integer(c_int)                       :: nng_tls_config_ca_chain
        end function nng_tls_config_ca_chain

        ! int nng_tls_config_ca_file(nng_tls_config *cfg, const char *path)
        function nng_tls_config_ca_file(cfg, path) bind(c, name='nng_tls_config_ca_file')
            import :: c_char, c_int, c_ptr
            implicit none
            type(c_ptr),       intent(in), value :: cfg
            character(c_char), intent(in)        :: path
            integer(c_int)                       :: nng_tls_config_ca_file
        end function nng_tls_config_ca_file

        ! int nng_tls_config_cert_key_file(nng_tls_config *cfg, const char *path, const char *pass)
        function nng_tls_config_cert_key_file(cfg, path, pass) bind(c, name='nng_tls_config_cert_key_file')
            import :: c_char, c_int, c_ptr
            implicit none
            type(c_ptr),       intent(in), value :: cfg
            character(c_char), intent(in)        :: path
            character(c_char), intent(in)        :: pass
            integer(c_int)                       :: nng_tls_config_cert_key_file
        end function nng_tls_config_cert_key_file

        ! void nng_tls_config_free(nng_tls_config *cfg)
        subroutine nng_tls_config_free_(cfg) bind(c, name='nng_tls_config_free')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: cfg
        end subroutine nng_tls_config_free_

        ! void nng_tls_config_hold(nng_tls_config *cfg)
        subroutine nng_tls_config_hold(cfg) bind(c, name='nng_tls_config_hold')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: cfg
        end subroutine nng_tls_config_hold

        ! int nng_tls_config_key(nng_tls_config *cfg, const uint8_t *key, size_t sz)
        function nng_tls_config_key(cfg, key, sz) bind(c, name='nng_tls_config_key')
            import :: c_int, c_ptr, c_size_t, c_uint8_t
            implicit none
            type(c_ptr),        intent(in), value :: cfg
            integer(c_uint8_t), intent(in)        :: key(*)
            integer(c_size_t) , intent(in), value :: sz
            integer(c_int)                        :: nng_tls_config_key
        end function nng_tls_config_key

        ! int nng_tls_config_own_cert(nng_tls_config *cfg, const char *cert, const char *key, const char *pass)
        function nng_tls_config_own_cert(cfg, cert, key, pass) bind(c, name='nng_tls_config_own_cert')
            import :: c_char, c_int, c_ptr
            implicit none
            type(c_ptr),       intent(in), value :: cfg
            character(c_char), intent(in)        :: cert
            character(c_char), intent(in)        :: key
            character(c_char), intent(in)        :: pass
            integer(c_int)                       :: nng_tls_config_own_cert
        end function nng_tls_config_own_cert

        ! int nng_tls_config_pass(nng_tls_config *cfg, const char *pass)
        function nng_tls_config_pass(cfg, pass) bind(c, name='nng_tls_config_pass')
            import :: c_char, c_int, c_ptr
            implicit none
            type(c_ptr),       intent(in), value :: cfg
            character(c_char), intent(in)        :: pass
            integer(c_int)                       :: nng_tls_config_pass
        end function nng_tls_config_pass

        ! int nng_tls_config_psk(nng_tls_config *cfg, const char *identity, const uint8_t *key, size_t key_len)
        function nng_tls_config_psk(cfg, identity, key, key_len) bind(c, name='nng_tls_config_psk')
            import :: c_char, c_int, c_ptr, c_size_t, c_uint8_t
            implicit none
            type(c_ptr),        intent(in), value :: cfg
            character(c_char),  intent(in)        :: identity
            integer(c_uint8_t), intent(in)        :: key(*)
            integer(c_size_t),  intent(in), value :: key_len
            integer(c_int)                        :: nng_tls_config_psk
        end function nng_tls_config_psk

        ! int nng_tls_config_server_name(nng_tls_config *cfg, const char *name)
        function nng_tls_config_server_name(cfg, name) bind(c, name='nng_tls_config_server_name')
            import :: c_char, c_int, c_ptr
            implicit none
            type(c_ptr),       intent(in), value :: cfg
            character(c_char), intent(in)        :: name
            integer(c_int)                       :: nng_tls_config_server_name
        end function nng_tls_config_server_name

        ! int nng_tls_config_version(nng_tls_config *cfg, nng_tls_version min_ver, nng_tls_version max_ver)
        function nng_tls_config_version(cfg, min_ver, max_ver) bind(c, name='nng_tls_config_version')
            import :: c_int, c_ptr
            implicit none
            type(c_ptr),    intent(in), value :: cfg
            integer(c_int), intent(in), value :: min_ver
            integer(c_int), intent(in), value :: max_ver
            integer(c_int)                    :: nng_tls_config_version
        end function nng_tls_config_version

        ! const char *nng_tls_engine_description(void)
        function nng_tls_engine_description() bind(c, name='nng_tls_engine_description')
            import :: c_ptr
            implicit none
            type(c_ptr) :: nng_tls_engine_description
        end function nng_tls_engine_description

        ! bool nng_tls_engine_fips_mode(void)
        function nng_tls_engine_fips_mode() bind(c, name='nng_tls_engine_fips_mode')
            import :: c_bool
            implicit none
            logical(c_bool) :: nng_tls_engine_fips_mode
        end function nng_tls_engine_fips_mode

        ! const char *nng_tls_engine_name(void)
        function nng_tls_engine_name() bind(c, name='nng_tls_engine_name')
            import :: c_ptr
            implicit none
            type(c_ptr) :: nng_tls_engine_name
        end function nng_tls_engine_name

        ! void nng_udp_close(nng_udp *udp)
        subroutine nng_udp_close(udp) bind(c, name='nng_udp_close')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: udp
        end subroutine nng_udp_close

        ! int nng_udp_multicast_membership(nng_udp *udp, nng_sockaddr *sa, bool join)
        function nng_udp_multicast_membership(udp, sa, join) bind(c, name='nng_udp_multicast_membership')
            import :: c_bool, c_int, c_ptr
            implicit none
            type(c_ptr),     intent(in), value :: udp
            type(c_ptr),     intent(in), value :: sa
            logical(c_bool), intent(in), value :: join
            integer(c_int)                     :: nng_udp_multicast_membership
        end function nng_udp_multicast_membership

        ! int nng_udp_open(nng_udp **udpp, nng_sockaddr *sa)
        function nng_udp_open(udpp, sa) bind(c, name='nng_udp_open')
            import :: c_int, c_ptr
            implicit none
            type(c_ptr), intent(out)       :: udpp
            type(c_ptr), intent(in), value :: sa
            integer(c_int)                 :: nng_udp_open
        end function nng_udp_open

        ! void nng_udp_recv(nng_udp *udp, nng_aio *aioaio)
        subroutine nng_udp_recv(udp, aioaio) bind(c, name='nng_udp_recv')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: udp
            type(c_ptr), intent(in), value :: aioaio
        end subroutine nng_udp_recv

        ! void nng_udp_send(nng_udp *udp, nng_aio *aioaio)
        subroutine nng_udp_send(udp, aioaio) bind(c, name='nng_udp_send')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: udp
            type(c_ptr), intent(in), value :: aioaio
        end subroutine nng_udp_send

        ! int nng_udp_sockname(nng_udp *udp, nng_sockaddr *sa)
        function nng_udp_sockname(udp, sa) bind(c, name='nng_udp_sockname')
            import :: c_int, c_ptr
            implicit none
            type(c_ptr), intent(in), value :: udp
            type(c_ptr), intent(in), value :: sa
            integer(c_int)                 :: nng_udp_sockname
        end function nng_udp_sockname

        ! void nng_udp_stop(nng_udp *udp)
        subroutine nng_udp_stop(udp) bind(c, name='nng_udp_stop')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: udp
        end subroutine nng_udp_stop

        ! nng_err nng_url_clone(nng_url **dstp, const nng_url *src)
        function nng_url_clone(dstp, src) bind(c, name='nng_url_clone')
            import :: c_ptr, nng_err
            implicit none
            type(c_ptr), intent(out)       :: dstp
            type(c_ptr), intent(in), value :: src
            integer(nng_err)               :: nng_url_clone
        end function nng_url_clone

        ! const char *nng_url_fragment(const nng_url *url)
        function nng_url_fragment(url) bind(c, name='nng_url_fragment')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: url
            type(c_ptr)                    :: nng_url_fragment
        end function nng_url_fragment

        ! void nng_url_free(nng_url *url)
        subroutine nng_url_free_(url) bind(c, name='nng_url_free')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: url
        end subroutine nng_url_free_

        ! const char *nng_url_hostname(const nng_url *url)
        function nng_url_hostname(url) bind(c, name='nng_url_hostname')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: url
            type(c_ptr)                    :: nng_url_hostname
        end function nng_url_hostname

        ! nng_err nng_url_parse(nng_url **urlp, const char *raw)
        function nng_url_parse(urlp, raw) bind(c, name='nng_url_parse')
            import :: c_char, c_ptr, nng_err
            implicit none
            type(c_ptr),       intent(out) :: urlp
            character(c_char), intent(in)  :: raw
            integer(nng_err)               :: nng_url_parse
        end function nng_url_parse

        ! const char *nng_url_path(const nng_url *url)
        function nng_url_path(url) bind(c, name='nng_url_path')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: url
            type(c_ptr)                    :: nng_url_path
        end function nng_url_path

        ! uint32_t nng_url_port(const nng_url *url)
        function nng_url_port(url) bind(c, name='nng_url_port')
            import :: c_ptr, c_uint32_t
            implicit none
            type(c_ptr), intent(in), value :: url
            integer(c_uint32_t)            :: nng_url_port
        end function nng_url_port

        ! const char *nng_url_query(const nng_url *url)
        function nng_url_query(url) bind(c, name='nng_url_query')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: url
            type(c_ptr)                    :: nng_url_query
        end function nng_url_query

        ! void nng_url_resolve_port(nng_url *url, uint32_t port)
        subroutine nng_url_resolve_port(url, port) bind(c, name='nng_url_resolve_port')
            import :: c_ptr, c_uint32_t
            implicit none
            type(c_ptr),         intent(in), value :: url
            integer(c_uint32_t), intent(in), value :: port
        end subroutine nng_url_resolve_port

        ! const char *nng_url_scheme(const nng_url *url)
        function nng_url_scheme(url) bind(c, name='nng_url_scheme')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: url
            type(c_ptr)                    :: nng_url_scheme
        end function nng_url_scheme

        ! int nng_url_sprintf(char *str, size_t sz, const nng_url *url)
        function nng_url_sprintf(str, sz, url) bind(c, name='nng_url_sprintf')
            import :: c_char, c_int, c_ptr, c_size_t
            implicit none
            character(c_char), intent(in)        :: str
            integer(c_size_t), intent(in), value :: sz
            type(c_ptr),       intent(in), value :: url
            integer(c_int)                       :: nng_url_sprintf
        end function nng_url_sprintf

        ! const char *nng_url_userinfo(const nng_url *url)
        function nng_url_userinfo(url) bind(c, name='nng_url_userinfo')
            import :: c_ptr
            implicit none
            type(c_ptr), intent(in), value :: url
            type(c_ptr)                    :: nng_url_userinfo
        end function nng_url_userinfo

        ! const char *nng_version(void)
        function nng_version_() bind(c, name='nng_version')
            import :: c_ptr
            implicit none
            type(c_ptr) :: nng_version_
        end function nng_version_
    end interface
contains
    ! void nng_aio_free(nng_aio *aio)
    subroutine nng_aio_free(aio)
        type(c_ptr), intent(inout) :: aio

        call nng_aio_free_(aio)
        aio = c_null_ptr
    end subroutine nng_aio_free

    ! void nng_cv_free(nng_cv *cv)
    subroutine nng_cv_free(cv)
        type(c_ptr), intent(inout) :: cv

        call nng_cv_free_(cv)
        cv = c_null_ptr
    end subroutine nng_cv_free

    ! void nng_free(void *ptr, size_t size)
    subroutine nng_free(ptr, size)
        type(c_ptr),       intent(inout) :: ptr
        integer(c_size_t), intent(in)    :: size

        call nng_free_(ptr, size)
        ptr = c_null_ptr
    end subroutine nng_free

    ! void nng_id_map_free(nng_id_map *map)
    subroutine nng_id_map_free(map)
        type(c_ptr), intent(inout) :: map

        call nng_id_map_free_(map)
        map = c_null_ptr
    end subroutine nng_id_map_free

    ! void nng_msg_free(nng_msg *msg)
    subroutine nng_msg_free(msg)
        type(c_ptr), intent(inout) :: msg

        call nng_msg_free_(msg)
        msg = c_null_ptr
    end subroutine nng_msg_free

    ! void nng_mtx_free(nng_mtx *mtx)
    subroutine nng_mtx_free(mtx)
        type(c_ptr), intent(inout) :: mtx

        call nng_mtx_free_(mtx)
        mtx = c_null_ptr
    end subroutine nng_mtx_free

    ! const char *nng_stat_desc(nng_stat *stat)
    function nng_stat_desc(stat) result(str)
        type(c_ptr), intent(in)   :: stat
        character(:), allocatable :: str

        type(c_ptr) :: ptr

        ptr = nng_stat_desc_(stat)
        call c_f_str_ptr(ptr, str)
    end function nng_stat_desc

    ! const char *nng_stat_name(nng_stat *stat)
    function nng_stat_name(stat) result(str)
        type(c_ptr), intent(in)   :: stat
        character(:), allocatable :: str

        type(c_ptr) :: ptr

        ptr = nng_stat_name_(stat)
        call c_f_str_ptr(ptr, str)
    end function nng_stat_name

    ! const char *nng_stat_string(nng_stat *stat)
    function nng_stat_string(stat) result(str)
        type(c_ptr), intent(in)   :: stat
        character(:), allocatable :: str

        type(c_ptr) :: ptr

        ptr = nng_stat_string_(stat)
        call c_f_str_ptr(ptr, str)
    end function nng_stat_string

    ! void nng_stats_free(nng_stat *stat)
    subroutine nng_stats_free(stat)
        type(c_ptr), intent(inout) :: stat

        call nng_stats_free_(stat)
        stat = c_null_ptr
    end subroutine nng_stats_free

    ! const char *nng_str_sockaddr(const nng_sockaddr *sa, char *buf, size_t bufsz)
    function nng_str_sockaddr(sa) result(str)
        type(c_ptr), intent(in)   :: sa
        character(:), allocatable :: str

        character(NNG_MAXADDRLEN) :: buf
        type(c_ptr)               :: ptr

        ptr = nng_str_sockaddr_(sa, buf, len(buf, c_size_t))
        call c_f_str_ptr(ptr, str)
    end function nng_str_sockaddr

    ! void nng_stream_dialer_free(nng_stream_dialer *d)
    subroutine nng_stream_dialer_free(d)
        type(c_ptr), intent(inout) :: d

        call nng_stream_dialer_free_(d)
        d = c_null_ptr
    end subroutine nng_stream_dialer_free

    ! void nng_stream_free(nng_stream *stream)
    subroutine nng_stream_free(stream)
        type(c_ptr), intent(inout) :: stream

        call nng_stream_free_(stream)
        stream = c_null_ptr
    end subroutine nng_stream_free

    ! void nng_stream_listener_free(nng_stream_listener *l)
    subroutine nng_stream_listener_free(l)
        type(c_ptr), intent(inout) :: l

        call nng_stream_listener_free_(l)
        l = c_null_ptr
    end subroutine nng_stream_listener_free

    ! const char *nng_strerror(int err)
    function nng_strerror(err) result(str)
        integer, intent(in)       :: err
        character(:), allocatable :: str

        type(c_ptr) :: ptr

        ptr = nng_strerror_(err)
        call c_f_str_ptr(ptr, str)
    end function nng_strerror

    ! void nng_strfree(char *str)
    subroutine nng_strfree(str)
        type(c_ptr), intent(inout) :: str

        call nng_strfree_(str)
        str = c_null_ptr
    end subroutine nng_strfree

    ! void nng_tls_config_free(nng_tls_config *cfg)
    subroutine nng_tls_config_free(cfg)
        type(c_ptr), intent(inout) :: cfg

        call nng_tls_config_free_(cfg)
        cfg = c_null_ptr
    end subroutine nng_tls_config_free

    ! void nng_url_free(nng_url *url)
    subroutine nng_url_free(url)
        type(c_ptr), intent(inout) :: url

        call nng_url_free_(url)
        url = c_null_ptr
    end subroutine nng_url_free

    ! const char *nng_version(void)
    function nng_version() result(str)
        character(:), allocatable :: str

        type(c_ptr) :: ptr

        ptr = nng_version_()
        call c_f_str_ptr(ptr, str)
    end function nng_version
end module nng
